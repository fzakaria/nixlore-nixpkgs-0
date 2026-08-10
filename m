From: "dniku" <dniku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: fix generic launcher without setuptools
Date: Mon, 10 Aug 2026 14:23:01 +0000
Message-ID: <549078.rc3750362147@nixpkgs.nixlore.dev>
In-Reply-To: <549078.rc3731555652@nixpkgs.nixlore.dev>
References: <549078@nixpkgs.nixlore.dev> <549078.rc3731555652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549078#discussion_r3750362147
X-GitHub-Login: dniku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
> @@ -30,6 +31,14 @@ let
> [...]
>  
> +      patches = [
> +        (fetchpatch {
> +          name = "deluge-use-importlib-for-ui-entrypoints.patch";
> +          url = "https://github.com/deluge-torrent/deluge/commit/1a031d00094d4613667bcaadae57b548b7e1413b.patch";
> +          hash = "sha256-KfACbRs1yVr5PsRrXLp/RD8YT3Ow71bvuPZyKMDRmOA=";
> +        })
> +      ];

Done.
