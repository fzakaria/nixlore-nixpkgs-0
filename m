From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] caddy: 2.10.2 -> 2.11.1
Date: Mon, 23 Feb 2026 11:52:32 +0000
Message-ID: <493269.rc2840458581@nixpkgs.nixlore.dev>
In-Reply-To: <493269.patch.0abbc2c4c10c@nixpkgs.nixlore.dev>
References: <493269@nixpkgs.nixlore.dev> <493269.patch.0abbc2c4c10c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493269#discussion_r2840458581
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/caddy.nix b/nixos/tests/caddy.nix
> @@ -74,7 +74,7 @@
>            services.caddy = {
>              package = pkgs.caddy.withPlugins {
>                plugins = [ "github.com/caddyserver/replace-response@v0.0.0-20241211194404-3865845790a7" ];
> -              hash = "sha256-RrB0/qXL0mCvkxKaz8zhj5GWKEtOqItXP2ASYz7VdMU=";
> +              hash = "sha256-P6rYPJeJcKZgH/d29YQrPf68uWWuav2tQq/2+sVT3tg=";

I'm getting a error for this hash:

```
 error: hash mismatch in fixed-output derivation '/nix/store/m207wmlbrylil3rz5jfw9n4dwy6l40zk-caddy-src-with-plugins-9b8196a94dcec133c627ba33c9910da7-2.11.1.drv':
          specified: sha256-P6rYPJeJcKZgH/d29YQrPf68uWWuav2tQq/2+sVT3tg=
             got:    sha256-J/BslpbTH4m93bQSNkil1IJXPkfmWYShjolOceydrBM=
```
