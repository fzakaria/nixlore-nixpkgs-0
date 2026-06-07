From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.junit2html: 30.1.3 -> 31.1.3
Date: Sun, 07 Jun 2026 09:40:39 +0000
Message-ID: <520694.rc3369099713@nixpkgs.nixlore.dev>
In-Reply-To: <520694.patch.b8b3c3ad1830@nixpkgs.nixlore.dev>
References: <520694@nixpkgs.nixlore.dev> <520694.patch.b8b3c3ad1830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520694#discussion_r3369099713
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/junit2html/default.nix b/pkgs/development/python-modules/junit2html/default.nix
> @@ -1,33 +1,33 @@
> [...]
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ setuptools ];
>  
> -  propagatedBuildInputs = [ jinja2 ];
> -
> -  # Tests are not shipped with PyPi and source is not tagged
> -  doCheck = false;

Could you add `pytestCheckHook` please?
