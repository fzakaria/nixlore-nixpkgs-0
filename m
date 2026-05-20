From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Contracts for file backups
Date: Wed, 20 May 2026 22:30:19 +0000
Message-ID: <522054.rc3277561062@nixpkgs.nixlore.dev>
In-Reply-To: <522054.patch.f8ea94f21622@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev> <522054.patch.f8ea94f21622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054#discussion_r3277561062
X-GitHub-Login: KiaraGrouwstra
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

```suggestion
                    result = {
```
so, input/output terminology takes the perspective from the provider, yet gets more confusing from the perspective of the consumer, where that `output` is mostly something that comes in
