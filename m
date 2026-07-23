From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-frontmatter: 1.1.0 -> 1.3.0
Date: Thu, 23 Jul 2026 18:18:08 +0000
Message-ID: <544649.rc3640388330@nixpkgs.nixlore.dev>
In-Reply-To: <544649.rc3638856296@nixpkgs.nixlore.dev>
References: <544649@nixpkgs.nixlore.dev> <544649.rc3638856296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544649#discussion_r3640388330
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-frontmatter/default.nix b/pkgs/development/python-modules/python-frontmatter/default.nix
> @@ -2,34 +2,35 @@
> [...]
> -  ];
> +  build-system = [ uv-build ];
> +
> +  dependencies = [ pyyaml ];
>  
>    # tries to import test.test, which conflicts with module
>    # exported by python interpreter
>    doCheck = false;

Yes they work now
