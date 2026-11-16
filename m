From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anybadge: 1.16.0 -> 1.18.0
Date: Mon, 16 Nov 2026 20:41:00 +0000
Message-ID: <588062.rc4591258765@nixpkgs.nixlore.dev>
In-Reply-To: <588062.patch.2e32f76df114@nixpkgs.nixlore.dev>
References: <588062@nixpkgs.nixlore.dev> <588062.patch.2e32f76df114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588062#discussion_r4591258765
X-GitHub-Login: NickCao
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

This is redundant, already set by pkgs/development/python-modules/setuptools-scm/setup-hook.sh
