From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Tue, 22 Sep 2026 16:40:11 +0000
Message-ID: <535319.rc4074053706@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc3921776147@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc3921776147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r4074053706
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -63,18 +94,286 @@ in
> [...]
> +                    description = "The path to the database file (only if the type of database is `sqlite`) or path to socket file (only if the type of database is `mysql|pgx`)";
> +                  };
> +                  type = lib.mkOption {
> +                    type = lib.types.enum [
> +                      "sqlite"
> +                      "mysql"
> +                      "pgx"
> +                    ];

Just added it in the next commit. Thanks for pointing this out!
