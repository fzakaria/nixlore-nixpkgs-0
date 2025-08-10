From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Sun, 10 Aug 2025 10:41:42 +0000
Message-ID: <428076.rc2265224025@nixpkgs.nixlore.dev>
In-Reply-To: <428076.rc2265013403@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.rc2265013403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2265224025
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -121,9 +121,9 @@ python3Packages.buildPythonApplication rec {
> [...]
>            nix = nixVersions.stable;
>          };
> -        with_nix_2_3 = nixos-rebuild-ng.override {
> -          # oldest / minimum supported version in nixpkgs
> -          nix = nixVersions.nix_2_3;
> +        with_nix_2_24 = nixos-rebuild-ng.override {
> +          # oldest supported version in nixpkgs
> +          nix = nixVersions.nix_2_24;

See https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2265223879
