From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hpcc: init at 1.5.0
Date: Sat, 28 Feb 2026 22:05:26 +0000
Message-ID: <493684.rc2867947390@nixpkgs.nixlore.dev>
In-Reply-To: <493684.patch.f1de73818348@nixpkgs.nixlore.dev>
References: <493684@nixpkgs.nixlore.dev> <493684.patch.f1de73818348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493684#discussion_r2867947390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hpcc/package.nix b/pkgs/by-name/hp/hpcc/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  buildInputs = [
> +    mpi
> +    blas
> +    lapack
> +  ];
> +
> +  postUnpack = ''
> +    cat > $sourceRoot/hpl/Make.nix << 'MAKEFILE'

What is the source of this? How do we want to maintain this?
