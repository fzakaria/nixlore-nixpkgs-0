From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rosec: init at 0.0.28
Date: Wed, 19 Aug 2026 16:36:36 +0000
Message-ID: <519494.rc3814905848@nixpkgs.nixlore.dev>
In-Reply-To: <519494.patch.ad500a8f37d1@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev> <519494.patch.ad500a8f37d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494#discussion_r3814905848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix b/pkgs/by-name/ro/rosec-bitwarden-sm/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nix-update-script,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: rec {
> +  pname = "rosec-bitwarden-sm";
> +
> +  inherit (rosec) src version;
> +
> +  sourceRoot = "${src.name}/${pname}";

```suggestion
  sourceRoot = "${src.name}/rosec-bitwarden-sm";
```
