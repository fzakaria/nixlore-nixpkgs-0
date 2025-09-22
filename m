From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-survival: 0.24.1 -> 0.25.0
Date: Mon, 22 Sep 2025 22:01:39 +0000
Message-ID: <445334.rc2370397861@nixpkgs.nixlore.dev>
In-Reply-To: <445334.patch.e634d71fac12@nixpkgs.nixlore.dev>
References: <445334@nixpkgs.nixlore.dev> <445334.patch.e634d71fac12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445334#discussion_r2370397861
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-survival/default.nix b/pkgs/development/python-modules/scikit-survival/default.nix
> @@ -1,40 +1,55 @@
> [...]
> +
> +  build-system = [
>      cython
> +    numpy
> +    scikit-learn
> +    setuptools
>      setuptools-scm
>    ];

And `packaging`?
