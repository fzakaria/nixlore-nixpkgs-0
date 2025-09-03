From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verve: init at 0.3.2
Date: Wed, 03 Sep 2025 06:57:07 +0000
Message-ID: <439762.rc2317956671@nixpkgs.nixlore.dev>
In-Reply-To: <439762.patch.79756671ee96@nixpkgs.nixlore.dev>
References: <439762@nixpkgs.nixlore.dev> <439762.patch.79756671ee96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439762#discussion_r2317956671
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verve/package.nix b/pkgs/by-name/ve/verve/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  cargoRoot = "src-tauri";
> +  buildAndTestSubdir = finalAttrs.cargoRoot;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A Modern Open-Source Launcher alternative to Raycast.";

```suggestion
    description = "Modern Open-Source Launcher alternative to Raycast";
```
