From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimmm: 0.4.0 -> 0.5.0
Date: Thu, 23 Jul 2026 17:54:31 +0000
Message-ID: <526015.rc3640249308@nixpkgs.nixlore.dev>
In-Reply-To: <526015.patch.c274bda53f16@nixpkgs.nixlore.dev>
References: <526015@nixpkgs.nixlore.dev> <526015.patch.c274bda53f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526015#discussion_r3640249308
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nimmm/package.nix b/pkgs/by-name/ni/nimmm/package.nix
> @@ -8,20 +8,19 @@
> [...]
> +    hash = "sha256-NK2OH5eAlcityUdz9p95Y7iNOX39ed0Krdns1+2NKLU=";
>    };
>  
>    lockFile = ./lock.json;
>  
>    buildInputs = [
>      termbox
> -    pcre

the top-level argument should also have been removed
