From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Thu, 01 Oct 2026 19:11:28 +0000
Message-ID: <544112.rc4159425245@nixpkgs.nixlore.dev>
In-Reply-To: <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev> <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#discussion_r4159425245
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/scholarsome.nix b/nixos/modules/services/web-apps/scholarsome.nix
> @@ -0,0 +1,281 @@
> [...]
> +    database = {
> +      createLocally = mkOption {
> +        type = types.bool;
> +        default = true;
> +        description = ''
> +          Whether to automatically create a local MariaDB instance.
> +
> +          When bringing your own, don't forget to set `DATABASE_URL` in your {option}`environmentFile`.

```suggestion
          When bringing your own, don't forget to set `DATABASE_URL` in your [](#opt-services.scholarsome.environmentFile).
```

you can actually build the nixos manual yourself using `nix-build nixos/release.nix -A manual.x86_64-linux` to check that the links render correctly
