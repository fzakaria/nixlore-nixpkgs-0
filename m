From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glitchtip: 5.2.1 -> 6.0.9 -> 6.1.4
Date: Sat, 07 Mar 2026 16:38:31 +0000
Message-ID: <497264.rc2900043695@nixpkgs.nixlore.dev>
In-Reply-To: <497264.patch.7bfe8919ea50@nixpkgs.nixlore.dev>
References: <497264@nixpkgs.nixlore.dev> <497264.patch.7bfe8919ea50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497264#discussion_r2900043695
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
> @@ -132,49 +146,79 @@ in
> [...]
> +      [ "services" "glitchtip" "port" ]
> +      [ "services" "glitchtip" "settings" "GRANIAN_PORT" ]
> +    )
> +    (lib.mkRemovedOptionModule [ "services" "glitchtip" "celery" "extraArgs" ]
> +      "Glitchtip 6 migrated away from celery. Please check the upstream docs how to handle your usecase now."
> +    )
> +    (lib.mkRemovedOptionModule [ "services" "glitchtip" "gunicorn" "extraArgs" ]
> +      "Glitchtip 6 migrated away from celery. Please check the upstream docs how to handle your usecase now."

```suggestion
      "Glitchtip 6 migrated away from gunicorn. Please check the upstream docs how to handle your usecase now."
```
