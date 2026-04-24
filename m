From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Fri, 24 Apr 2026 14:29:05 +0000
Message-ID: <512100.rc3138357716@nixpkgs.nixlore.dev>
In-Reply-To: <512100.patch.058e1d54ee84@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.patch.058e1d54ee84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r3138357716
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnu-config/package.nix b/pkgs/by-name/gn/gnu-config/package.nix
> @@ -11,23 +11,23 @@
> [...]
> -    hash = "sha256-/jovMvuv9XhIcyVJ9I2YP9ZSYCTsLw9ancdcL0NZo6Y=";
> +    hash = "sha256-JrhS91pjdEg2CpVpMUOffoGL9jFQ6q25uFSENHYo0f0=";
>    };
>  in
>  stdenv.mkDerivation {
>    pname = "gnu-config";
> -  version = "2024-01-01";
> +  version = "2025-07-09";

this version of gnu-config contains updates that include ios-simulator triples, making life easier in nixpkgs for that target
