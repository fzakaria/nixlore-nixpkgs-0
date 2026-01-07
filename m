From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.returns: fix test and re-enable mypy tests
Date: Wed, 07 Jan 2026 20:30:49 +0000
Message-ID: <476911.rc2669983766@nixpkgs.nixlore.dev>
In-Reply-To: <476911.patch.39c0ab7e9a06@nixpkgs.nixlore.dev>
References: <476911@nixpkgs.nixlore.dev> <476911.patch.39c0ab7e9a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476911#discussion_r2669983766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-aio/default.nix b/pkgs/development/python-modules/pytest-aio/default.nix
> @@ -16,16 +16,16 @@
> [...]
> +  disabled = pythonOlder "3.10";
>  
>    src = fetchFromGitHub {
>      owner = "klen";
>      repo = "pytest-aio";
> -    tag = version;
> -    hash = "sha256-6RxYn8/HAvXv1AEgSIEOLiaBkGgTcqQhWK+xbtxgj/o=";
> +    rev = "43681bcfc6d2ee07bf9397a1b42d1ccfbb891deb";

https://github.com/klen/pytest-aio/issues/10
