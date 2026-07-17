From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/neo4j: add ssl.policies.<name>.enable
Date: Fri, 17 Jul 2026 09:10:55 +0000
Message-ID: <451958.rc3601868759@nixpkgs.nixlore.dev>
In-Reply-To: <451958.patch.17234a81c728@nixpkgs.nixlore.dev>
References: <451958@nixpkgs.nixlore.dev> <451958.patch.17234a81c728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451958#discussion_r3601868759
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -467,6 +468,14 @@ in
> [...]
>                options = {
> +                enable = lib.mkOption {
> +                  type = lib.types.bool;
> +                  default = false;
> +                  description = ''
> +                    Setting this to `true` enables this policy.
> +                  '';
> +                };

```suggestion
                enable = lib.mkEnableOption "this policy";
```
