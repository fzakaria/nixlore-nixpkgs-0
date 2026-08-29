From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Sat, 29 Aug 2026 23:30:58 +0000
Message-ID: <550046.rc3887958722@nixpkgs.nixlore.dev>
In-Reply-To: <550046.rc3885700342@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.rc3885700342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3887958722
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    hash = "sha256-aTDd6+mc3DIE5FiaPVjjorJ0r8RfodhEVCs3o2zHbZk=";
> +  };
> +
> +  rubyEnv = bundlerEnv {
> +    name = "greenlight-env-${finalAttrs.version}";
> +    inherit ruby;
> +    gemfile = "${finalAttrs.src}/Gemfile";
> +    lockfile = ./Gemfile.lock;

Added a note to the upstream PR
