From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balatro-mod-manager: init at 0.4.0
Date: Tue, 10 Feb 2026 20:19:18 +0000
Message-ID: <488158.rc2790087140@nixpkgs.nixlore.dev>
In-Reply-To: <488158.rc2788788058@nixpkgs.nixlore.dev>
References: <488158@nixpkgs.nixlore.dev> <488158.rc2788788058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488158#discussion_r2790087140
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +      writableTmpDirAsHomeHook
> +    ];
> +
> +    dontConfigure = true;
> +
> +    buildPhase = ''
> +      runHook preBuild
> +      export BUN_INSTALL_CACHE_DIR=$PWD/.bun_cache

Fixed in latest commit
