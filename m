From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cwltool: 3.1.20250110105449 -> 3.1.20250925164626
Date: Wed, 29 Oct 2025 00:25:47 +0000
Message-ID: <448423.rc2471424025@nixpkgs.nixlore.dev>
In-Reply-To: <448423.rc2450238358@nixpkgs.nixlore.dev>
References: <448423@nixpkgs.nixlore.dev> <448423.rc2450238358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448423#discussion_r2471424025
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwltool/package.nix b/pkgs/by-name/cw/cwltool/package.nix
> @@ -1,57 +1,39 @@
> [...]
> -  build-system = with py.pkgs; [
> +  build-system = with python3Packages; [
>      setuptools
>      setuptools-scm
>    ];
> 
> -  nativeBuildInputs = [ git ];
> +  nativeBuildInputs = [ gitMinimal ];

Well it seems that it was not necessary anyway, not the package maintainer, so i dont know about why it was present
