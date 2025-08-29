From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kb-python: init at 0.30.1
Date: Fri, 29 Aug 2025 08:35:46 +0000
Message-ID: <438016.rc2309548172@nixpkgs.nixlore.dev>
In-Reply-To: <438016.rc2308503939@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev> <438016.rc2308503939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016#discussion_r2309548172
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyseq-align/default.nix b/pkgs/development/python-modules/pyseq-align/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cython
> +    setuptools
> +  ];
> +
> +  doCheck = false; # TODO re-enable test if possible

It didn't work with pytest. According to the makefile, it uses nosetests. Do you think that's why it fails?
