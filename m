From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Wed, 01 Jul 2026 13:44:22 +0000
Message-ID: <479404.rc3506412478@nixpkgs.nixlore.dev>
In-Reply-To: <479404.patch.95f3d6da26f2@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev> <479404.patch.95f3d6da26f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#discussion_r3506412478
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openarc/package.nix b/pkgs/by-name/op/openarc/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  pkg-config,
> +  python3,
> +  python3Packages,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "openarc";
> +  version = "1.3.0";
> +

```suggestion

  __structuredAttrs = true;
  strictDeps = true;

```
This is required for new packages.
