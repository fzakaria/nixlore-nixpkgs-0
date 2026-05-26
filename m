From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Tue, 26 May 2026 23:14:22 +0000
Message-ID: <496325.rc3307413434@nixpkgs.nixlore.dev>
In-Reply-To: <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r3307413434
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,387 @@
> [...]
> +  urlOption = mkOption {
> +    type = types.nullOr types.str;
> +    default = null;
> +    example = "https://forge.example.com";
> +    description = ''
> +      Base URL of your Forgejo instance.
> +
> +      Can also be specified in `settings.servier.connections`

Minor spelling mistake `settings.servier.connections` -> `settings.server.connections`
