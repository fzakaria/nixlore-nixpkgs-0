From: "the-mathematicaster" <the-mathematicaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cooklang-chef: init at version 0.10.2
Date: Sun, 16 Nov 2025 19:57:56 +0000
Message-ID: <460760.rc2532195574@nixpkgs.nixlore.dev>
In-Reply-To: <460760.rc2529618494@nixpkgs.nixlore.dev>
References: <460760@nixpkgs.nixlore.dev> <460760.rc2529618494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460760#discussion_r2532195574
X-GitHub-Login: the-mathematicaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cooklang-chef/package.nix b/pkgs/by-name/co/cooklang-chef/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    installShellFiles
> +  ];
> +
> +  postInstall = ''
> +    # Without setting $XDG_CONFIG_HOME, `chef` will complain when trying to generate completion scripts
> +    export XDG_CONFIG_HOME=$out/share
> +
> +    for s in bash fish zsh; do

Thank you for the fixes!
