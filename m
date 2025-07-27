From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanban-bash: init at 0-unstable-2025-09-16
Date: Sun, 27 Jul 2025 17:21:34 +0000
Message-ID: <428701.rc2234066916@nixpkgs.nixlore.dev>
In-Reply-To: <428701.rc2234065994@nixpkgs.nixlore.dev>
References: <428701@nixpkgs.nixlore.dev> <428701.rc2234065994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428701#discussion_r2234066916
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanban-bash/package.nix b/pkgs/by-name/ka/kanban-bash/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +        ncurses # tput
> +        util-linux # column
> +        coreutils
> +      ]}
> +    runHook postBuild
> +  '';
> +  # from .travis.yml
> +  checkPhase = ''

ok got it. installCheckPhase runs after fixupPhase so it can be used for this.
