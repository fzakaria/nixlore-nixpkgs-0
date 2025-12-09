From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: add extraArgs option
Date: Tue, 09 Dec 2025 07:43:34 +0000
Message-ID: <460724.rc2601466822@nixpkgs.nixlore.dev>
In-Reply-To: <460724.rc2600649135@nixpkgs.nixlore.dev>
References: <460724@nixpkgs.nixlore.dev> <460724.rc2600649135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460724#discussion_r2601466822
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -276,6 +276,11 @@ in
>                  ];
>                  description = "What actions can be performed with this SSH key. See ssh_filter_btrbk(1) for details";
>                };
> +              extraArgs = mkOption {
> +                type = str;
> +                description = "Additional arguments to pass to ssh_filter_btrbk";
> +                example = "--log --restrict-path <path>";
> +              };

Done, thanks
