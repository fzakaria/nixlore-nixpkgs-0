From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.61 -> 1.0.73
Date: Wed, 08 Jul 2026 10:48:02 +0000
Message-ID: <534884.rc3543297261@nixpkgs.nixlore.dev>
In-Reply-To: <534884.patch.edfe37f3b400@nixpkgs.nixlore.dev>
References: <534884@nixpkgs.nixlore.dev> <534884.patch.edfe37f3b400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534884#discussion_r3543297261
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-cli/update.sh b/pkgs/by-name/gi/github-copilot-cli/update.sh
> @@ -0,0 +1,26 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash nix-update common-updater-scripts nix jq

This seems an odd set of packages to list: bash and nix-update aren't used in the script, while curl and gnused are both required.
