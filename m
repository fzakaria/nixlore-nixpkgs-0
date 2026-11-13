From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pelican-panel: add postgresql support
Date: Fri, 13 Nov 2026 14:50:34 +0000
Message-ID: <587585.rc4564747510@nixpkgs.nixlore.dev>
In-Reply-To: <587585.rc4564538612@nixpkgs.nixlore.dev>
References: <587585@nixpkgs.nixlore.dev> <587585.rc4564538612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587585#discussion_r4564747510
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -115,6 +114,26 @@ in
> [...]
> +      };
> +      createLocally = mkOption {
> +        type = types.bool;
> +        default = true;
> +        description = ''
> +          If set to `true` the database gets created locally.
> +          If set to `false`, please set the environment variables according to your needs.
> +          This maybe helps: https://github.com/pelican/panel/blob/main/config/database.php

Something like `See more [here](https://github.com/pelican/panel/blob/main/config/database.php)`
