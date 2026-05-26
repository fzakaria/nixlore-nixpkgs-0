From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.virtualenv-clone: migrate to pyproject
Date: Tue, 26 May 2026 00:47:42 +0000
Message-ID: <524182.rc3300513878@nixpkgs.nixlore.dev>
In-Reply-To: <524182.rc3300489047@nixpkgs.nixlore.dev>
References: <524182@nixpkgs.nixlore.dev> <524182.rc3300489047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524182#discussion_r3300513878
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv-clone/default.nix b/pkgs/development/python-modules/virtualenv-clone/default.nix
> @@ -4,20 +4,23 @@
> [...]
>      hash = "sha256-qrN74IwLRqiVPxU8gVhdiM34yBmiS/5ot07uroYPDVw=";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    postPatch = ''
>      substituteInPlace tests/__init__.py \
>        --replace-fail "'virtualenv'" "'${virtualenv}/bin/virtualenv'" \

Indeed :)
