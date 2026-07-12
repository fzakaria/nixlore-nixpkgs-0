From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.61 -> 1.0.73
Date: Sun, 12 Jul 2026 14:52:30 +0000
Message-ID: <534884.rc3566522767@nixpkgs.nixlore.dev>
In-Reply-To: <534884.rc3543297261@nixpkgs.nixlore.dev>
References: <534884@nixpkgs.nixlore.dev> <534884.rc3543297261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534884#discussion_r3566522767
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-cli/update.sh b/pkgs/by-name/gi/github-copilot-cli/update.sh
> @@ -0,0 +1,26 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash nix-update common-updater-scripts nix jq

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22nix-shell%20-i%20bash%20-p%20bash%20nix-update%20common-updater-scripts%20nix%20jq%22&type=code

This part is also used by other update scripts in NixOS/nixpkgs, so I think it's fine as is.
gnugrep and sed are probably not needed because they're included by default in the GitHub Actions runner.
