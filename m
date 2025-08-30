From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sebaubuntu-libs: init at 1.5.0-unstable-2025-07-25
Date: Sat, 30 Aug 2025 07:15:48 +0000
Message-ID: <433029.rc2311827117@nixpkgs.nixlore.dev>
In-Reply-To: <433029.patch.4c8782880f04@nixpkgs.nixlore.dev>
References: <433029@nixpkgs.nixlore.dev> <433029.patch.4c8782880f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433029#discussion_r2311827117
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sebaubuntu-libs/default.nix b/pkgs/development/python-modules/sebaubuntu-libs/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  poetry-core,
> +  pyelftools,
> +  requests,
> +}:
> +
> +buildPythonPackage {
> +  pname = "sebaubuntu-libs";
> +  version = "1.5.0-unstable-2025-07-25";

I don't think it's necessary to adopt the unstable version. There are no significant changes compared to v1.5.0.
https://github.com/sebaubuntu-python/sebaubuntu_libs/compare/v1.5.0...d71307e3bf57d2941e729aa5aa67d7d37b217d89
