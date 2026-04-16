From: "m-ober" <m-ober@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] strichliste: init at 2.0.0
Date: Thu, 16 Apr 2026 08:37:22 +0000
Message-ID: <510427.rc3091824846@nixpkgs.nixlore.dev>
In-Reply-To: <510427.patch.e1ba5571e4b6@nixpkgs.nixlore.dev>
References: <510427@nixpkgs.nixlore.dev> <510427.patch.e1ba5571e4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510427#discussion_r3091824846
X-GitHub-Login: m-ober
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/strichliste.nix b/nixos/modules/services/web-apps/strichliste.nix
> @@ -0,0 +1,516 @@
> [...]
> +            '';
> +          };
> +          DATABASE_URL = mkOption {
> +            type = types.str;
> +            default = "pdo-sqlite:///var/lib/strichliste/db.sqlite";
> +            example = "postgresql://strichliste@localhost/strichliste?host=/run/postgresql";
> +            description = ''
> +              See https://www.doctrine-project.org/projects/doctrine-dbal/en/4.4/reference/configuration.html#driver> for possible drivers and options.

I think an angle bracket is missing
```suggestion
              See <https://www.doctrine-project.org/projects/doctrine-dbal/en/4.4/reference/configuration.html#driver> for possible drivers and options.
```
