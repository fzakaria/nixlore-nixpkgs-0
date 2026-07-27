From: "vitto4" <vitto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Mon, 27 Jul 2026 11:15:07 +0000
Message-ID: <544112.rc3656582472@nixpkgs.nixlore.dev>
In-Reply-To: <544112.rc3653481284@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev> <544112.rc3653481284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#discussion_r3656582472
X-GitHub-Login: vitto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scholarsome/package.nix b/pkgs/by-name/sc/scholarsome/package.nix
> @@ -0,0 +1,240 @@
> [...]
> +  ];
> +
> +  # Had to regenerate the `package-lock.json` for multiple reasons :
> +  #   [1] Getting buildNpmPackage to install the dependencies without failing with ENOTCACHED
> +  #   [2] Getting the package to build
> +  #   [3] Getting the package to build on a newer nodejs version (nodejs_26)
> +  #
> +  # Steps (inside a `nix shell nixpkgs#nodejs_26`) :

Agreed 👍
I moved a couple of them to a github comment. Tell me if I'm still being more verbose than desirable, I can remove some more !
