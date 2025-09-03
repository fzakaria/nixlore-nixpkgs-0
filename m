From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verve: init at 0.3.2
Date: Wed, 03 Sep 2025 07:00:12 +0000
Message-ID: <439762.rc2317963754@nixpkgs.nixlore.dev>
In-Reply-To: <439762.patch.79756671ee96@nixpkgs.nixlore.dev>
References: <439762@nixpkgs.nixlore.dev> <439762.patch.79756671ee96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439762#discussion_r2317963754
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verve/package.nix b/pkgs/by-name/ve/verve/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A Modern Open-Source Launcher alternative to Raycast.";
> +    homepage = "https://github.com/ParthJadhav/Verve";
> +    changelog = "https://github.com/ParthJadhav/Verve/releases/tag/${finalAttrs.version}";
> +
> +    license = lib.licenses.gpl3Only;

it's Affero GPL: https://github.com/ParthJadhav/Verve/blob/3dd33ed0fba9900d2054721c578dc68d302c14f8/src-tauri/Cargo.toml#L6
```suggestion
    license = lib.licenses.agpl3Only;
```
