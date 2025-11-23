From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitleaks: 8.28.0 -> 8.29.1
Date: Sun, 23 Nov 2025 10:03:23 +0000
Message-ID: <463444.c3567747685@nixpkgs.nixlore.dev>
In-Reply-To: <463444@nixpkgs.nixlore.dev>
References: <463444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463444#issuecomment-3567747685
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that the `versionCheckHook` needs an adjustment.

```bash
[...]
       >       --version                       version for gitleaks
       >
       > Use "gitleaks [command] --help" for more information about a command.
       > Did not find version 8.29.1 in the output of the command /nix/store/xgw1dnnpj25x0lb0qyfhrngpkqmnggqr-gitleaks-8.29.1/bin/gitleaks --version
       > gitleaks version version is set by build process
       For full logs, run:
         nix-store -l /nix/store/mbxbrqifzacx646c4yzpxai45di3mkv8-gitleaks-8.29.1.drv
error: Cannot build '/nix/store/mqhi0lp57mnpm1594xpkr9alz7ka6vhf-review-shell.drv'.
``
