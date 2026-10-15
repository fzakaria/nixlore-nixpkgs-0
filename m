From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-embed-video: init at 1.4.10
Date: Thu, 15 Oct 2026 10:43:09 +0000
Message-ID: <574056.rc4281983739@nixpkgs.nixlore.dev>
In-Reply-To: <574056.patch.976fec910a71@nixpkgs.nixlore.dev>
References: <574056@nixpkgs.nixlore.dev> <574056.patch.976fec910a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574056#discussion_r4281983739
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-embed-video/default.nix b/pkgs/development/python-modules/django-embed-video/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [
> +    readme

This is a build dependency
