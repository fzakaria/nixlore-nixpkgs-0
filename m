From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pgdog: init module
Date: Sun, 14 Jun 2026 22:58:36 +0000
Message-ID: <528005.rc3410395526@nixpkgs.nixlore.dev>
In-Reply-To: <528005.patch.92ee22ef8b96@nixpkgs.nixlore.dev>
References: <528005@nixpkgs.nixlore.dev> <528005.patch.92ee22ef8b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528005#discussion_r3410395526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/pgdog.nix b/nixos/modules/services/databases/pgdog.nix
> @@ -0,0 +1,225 @@
> [...]
> +    settings = mkOption {
> +      description = "General settings for PgDog inside of `pgdog.toml`, see https://docs.pgdog.dev/configuration/pgdog.toml/general/ for supported values.";
> +      default = { };
> +      type = types.submodule {
> +        freeformType = settingsFormat.type;
> +
> +        options = {
> +          # general section

```suggestion
```
