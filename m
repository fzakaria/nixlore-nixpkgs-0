From: "staslyakhov" <staslyakhov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.13.20 -> 2.0.8
Date: Mon, 04 May 2026 16:15:54 +0000
Message-ID: <512244.rc3182884977@nixpkgs.nixlore.dev>
In-Reply-To: <512244.rc3178032539@nixpkgs.nixlore.dev>
References: <512244@nixpkgs.nixlore.dev> <512244.rc3178032539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512244#discussion_r3182884977
X-GitHub-Login: staslyakhov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chipsec/package.nix b/pkgs/by-name/ch/chipsec/package.nix
> @@ -10,19 +10,22 @@
> [...]
> -    hash = "sha256-TSw/1NdPGefWXRMleXTeLWDgRw/m+luIQ0lF8UlgfLs=";
> +    hash = "sha256-SrQIEcRJHabrFRV50UJKnGmtq5kDpVKqbdq0W2+0Dqc=";
>    };
>  
>    patches = [
> -    ./log-path.diff
> +    ./patches/log-path.diff
> +    ./patches/namespace_packages.diff

I added a comment. This is something I raised to chipsec a while back but didn't get much of a response: https://github.com/chipsec/chipsec/issues/2685 .
