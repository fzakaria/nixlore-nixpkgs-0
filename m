From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Contracts for file backups
Date: Thu, 21 May 2026 21:06:05 +0000
Message-ID: <522054.rc3284338393@nixpkgs.nixlore.dev>
In-Reply-To: <522054.rc3277561062@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev> <522054.rc3277561062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054#discussion_r3284338393
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -830,6 +889,79 @@ in
> [...]
> +                        description = ''
> +                          File patterns to exclude.
> +                        '';
> +                        type = lib.types.listOf lib.types.str;
> +                        default = [ ];
> +                      };
> +                    };
> +                    output = {

Thinking about this more, I think now `response` makes more sense than `result`. Request-response is a common combination.
