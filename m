From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Mon, 25 May 2026 14:13:22 +0000
Message-ID: <496325.rc3298611135@nixpkgs.nixlore.dev>
In-Reply-To: <496325.rc3295725725@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.rc3295725725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r3298611135
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,417 @@
> [...]
> +                  Configuration for `forgejo-runner daemon`.
> +                  See <https://code.forgejo.org/forgejo/runner/src/branch/main/internal/pkg/config/config.example.yaml> for an example configuration.
> +                '';
> +
> +                type = types.submodule {
> +                  freeformType = settingsFormat.type;
> +
> +                  options.server.connections = mkOption {

I do at least disagree on the label configuration part. That one is crucial for defining what gets run. I'm full in settings mode, so I want them here.
