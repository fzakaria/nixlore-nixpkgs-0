From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: document difference between postgresql.target and postgresql.service
Date: Mon, 22 Dec 2025 19:22:27 +0000
Message-ID: <473313.rc2640983330@nixpkgs.nixlore.dev>
In-Reply-To: <473313.patch.7a6ec4a99d30@nixpkgs.nixlore.dev>
References: <473313@nixpkgs.nixlore.dev> <473313.patch.7a6ec4a99d30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473313#discussion_r2640983330
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -485,6 +485,37 @@ with hardening, it's considered a bug.
> [...]
> +  };
> +}
> +```
> +
> +::: {.note}
> +`wants` makes sure that `postgresql.target` is being started when `myservice.service` is started.
> +If it's necessary to restart `myservice` when `postgresql.target` gets restarted and `myservice.service`
> +fails to start if `postgresql.service` fails to start, use `requires` instead.

```suggestion
If it's necessary to restart `myservice` when `postgresql.target` gets restarted and `myservice.service` fails to start if `postgresql.service` fails to start, use `requires` instead.
```
