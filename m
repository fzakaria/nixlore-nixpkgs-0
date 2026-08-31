From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/opengist: init; opengist: add git to path
Date: Mon, 31 Aug 2026 18:34:20 +0000
Message-ID: <555141.rc3897264777@nixpkgs.nixlore.dev>
In-Reply-To: <555141.patch.cccd94beb82a@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev> <555141.patch.cccd94beb82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141#discussion_r3897264777
X-GitHub-Login: phanirithvij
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

I was recently made aware of https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-balancing-module-option-count from https://github.com/NixOS/nixpkgs/pull/554366#discussion_r3842780480

Do you think all the options here are needed? Only the important ones are useful.
