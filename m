From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anybadge: 1.16.0 -> 1.18.0
Date: Tue, 17 Nov 2026 09:07:09 +0000
Message-ID: <588062.rc4597426214@nixpkgs.nixlore.dev>
In-Reply-To: <588062.rc4591258765@nixpkgs.nixlore.dev>
References: <588062@nixpkgs.nixlore.dev> <588062.rc4591258765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588062#discussion_r4597426214
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anybadge/default.nix b/pkgs/development/python-modules/anybadge/default.nix
> @@ -11,25 +12,22 @@
> [...]
> -  '';
> -
>    build-system = [
>      setuptools
> +    setuptools-scm
>    ];
>  
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;

you are right, i already fix it . Thanks
