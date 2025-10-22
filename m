From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Wed, 22 Oct 2025 01:43:37 +0000
Message-ID: <445238.rc2450159430@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.a806564331be@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.a806564331be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r2450159430
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,300 @@
> [...]
> +        type = types.path;
> +        example = "/run/secrets/wanderer";
> +        description = ''
> +          Secrets like {env}`MEILI_MASTER_KEY` and {env}`POCKETBASE_ENCRYPTION_KEY`
> +          must be passed to the service without adding them to the world-readable Nix store.
> +
> +          This file needs to be available on the host on which `wanderer` is running.
> +          {env}`POCKETBASE_ENCRYPTION_KEYE` must be exactly 32 characters long.

```suggestion
          {env}`POCKETBASE_ENCRYPTION_KEY` must be exactly 32 characters long.
```
