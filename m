From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidcraft: init at 0.51.2
Date: Sun, 22 Nov 2026 13:13:41 +0000
Message-ID: <573809.rc4658246105@nixpkgs.nixlore.dev>
In-Reply-To: <573809.patch.ac4c597e2812@nixpkgs.nixlore.dev>
References: <573809@nixpkgs.nixlore.dev> <573809.patch.ac4c597e2812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573809#discussion_r4658246105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  libxcb,
> +  zenity,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "solidcraft";
> +  version = "0.45.0";
> +  __structuredAttrs = true;
> +  passthru.updateScript = nix-update-script { };

```suggestion
```
