From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/opengist: init; opengist: add git to path
Date: Tue, 01 Sep 2026 16:03:35 +0000
Message-ID: <555141.rc3905980382@nixpkgs.nixlore.dev>
In-Reply-To: <555141.rc3897264777@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev> <555141.rc3897264777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141#discussion_r3905980382
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opengist.nix b/nixos/modules/services/web-apps/opengist.nix
> @@ -0,0 +1,400 @@
> [...]
> +            description = ''
> +              Set the directory where the log file (opengist.log) is written.
> +              When set to null, will default to $OG_OPENGIST_HOME/log.
> +              $OG_OPENGIST_HOME can be set with the with the environment file (`services.opengist.environmentFile`) or with the option `services.opengist.settings.opengist-home`.
> +              You can also set this option via $OG_LOG_PATH in `services.opengist.environmentFile`.
> +            '';
> +          };
> +

All of the options aren't essential and opengist already sets the default. So i removed all of them. Let me know if you think we should keep some
