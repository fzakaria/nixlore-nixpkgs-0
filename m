From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rosec: init at 0.0.28
Date: Wed, 19 Aug 2026 16:35:50 +0000
Message-ID: <519494.rc3814900364@nixpkgs.nixlore.dev>
In-Reply-To: <519494.patch.08392c4798a3@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev> <519494.patch.08392c4798a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494#discussion_r3814900364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosec-gnome-keyring/package.nix b/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nix-update-script,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: rec {
> +  pname = "rosec-gnome-keyring";
> +
> +  inherit (rosec) src version;
> +
> +  sourceRoot = "${src.name}/${pname}";

```suggestion
  sourceRoot = "${src.name}/rosec-gnome-keyring";
```
using pname like this is an anti pattern
