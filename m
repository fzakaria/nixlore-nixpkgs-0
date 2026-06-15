From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostunnel: 1.8.4 -> 1.10.0
Date: Mon, 15 Jun 2026 22:04:10 +0000
Message-ID: <528177.rc3416841766@nixpkgs.nixlore.dev>
In-Reply-To: <528177.rc3416570363@nixpkgs.nixlore.dev>
References: <528177@nixpkgs.nixlore.dev> <528177.rc3416570363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528177#discussion_r3416841766
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
> @@ -9,16 +9,16 @@
> [...]
>      repo = "ghostunnel";
>      rev = "v${version}";
> -    hash = "sha256-NnRm1HEdfK6WI5ntilLSwdR2B5czG5CIcMFzl2TzEds=";
> +    hash = "sha256-BntQCauAgnaiNn31nrVEsHFvQv7zK6D0z/rInbCVTr0=";
>    };
>  
> -  vendorHash = "sha256-vP8OtjpYNMm1KkNfD3pmNrHh3HRy1GkzUbfLKWKhHbo=";
> +  vendorHash = null;

okay the patch to fix it was very small, so i've added that and a proper vendor hash.
