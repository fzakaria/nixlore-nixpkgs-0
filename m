From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 14:06:06 +0000
Message-ID: <487045.rc2777591508@nixpkgs.nixlore.dev>
In-Reply-To: <487045.rc2766015890@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.rc2766015890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2777591508
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -66,25 +70,74 @@ in
> [...]
> +                  fi
> +                '';
>            }
>            // lib.optionalAttrs (cfg.gamescopeSession.enable && gamescopeCfg.capSysNice) {
>              buildFHSEnv = pkgs.buildFHSEnv.override {
>                # use the setuid wrapped bubblewrap
>                bubblewrap = "${config.security.wrapperDir}/..";
> +              targetPkgs = p: [ p.millennium ];

implemented
