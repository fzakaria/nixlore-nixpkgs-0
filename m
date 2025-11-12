From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: Add support for bash/zsh completions
Date: Wed, 12 Nov 2025 17:38:05 +0000
Message-ID: <458634.rc2519217997@nixpkgs.nixlore.dev>
In-Reply-To: <458634.rc2518216169@nixpkgs.nixlore.dev>
References: <458634@nixpkgs.nixlore.dev> <458634.rc2518216169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458634#discussion_r2519217997
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -126,6 +133,12 @@ python3Packages.buildPythonApplication rec {
>      "tests/internals/cascache.py"
>    ];
>  
> +  postInstall = ''
> +    installShellCompletion --cmd bst \
> +      --bash $src/src/buildstream/data/bst \
> +      --zsh $src/src/buildstream/data/zsh/_bst

Many thanks for pointing out those oversights in your review. I've fixed it in HEAD.
