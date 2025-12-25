From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: use setupHook attribute on zig derivation
Date: Thu, 25 Dec 2025 07:08:45 +0000
Message-ID: <473413.c3691048635@nixpkgs.nixlore.dev>
In-Reply-To: <473413@nixpkgs.nixlore.dev>
References: <473413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473413#issuecomment-3691048635
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review` fails to bring up a shell.
> 
> ```
> error: build log of '/nix/store/flzp1vqbvmxzfchfxan5prksw4nzi5xf-cargo-lambda-1.8.6' is not available
> Posting comment on https://github.com/NixOS/nixpkgs/pull/473413
> $ /run/current-system/sw/bin/nom-shell --argstr local-system aarch64-linux --argstr nixpkgs-path /home/ross/.cache/nixpkgs-review/pr-473413-4/nixpkgs --argstr
>  nixpkgs-config-path /tmp/tmpbnv0n_en.nix --argstr attrs-path /home/ross/.cache/nixpkgs-review/pr-473413-4/attrs.nix --nix-path 'nixpkgs=/home/ross/.cache/nix
> pkgs-review/pr-473413-4/nixpkgs nixpkgs-overlays=/tmp/tmpw7jbmnub' /nix/store/s33x7rcapdcjvn0d5phlcrnsx7rlqwkk-nixpkgs-review/lib/python3.13/site-packages/nix
> pkgs_review/nix/review-shell.nix
> warning: unknown setting 'eval-cores'
> warning: unknown setting 'lazy-trees'
> warning: unknown setting 'eval-cores'
> warning: unknown setting 'lazy-trees'
> /nix/store/nfryf3g47bfpdg006jmvpwg2j0dx59md-zig-0.14.1/nix-support/setup-hook: 行 4: zigDefaultCpuFlag: 読み取り専用の変数です
> 
> $ git worktree remove -f /home/ross/.cache/nixpkgs-review/pr-473413-4/nixpkgs
> ```
> 
> Bash complains about `zigDefaultCpuFlag` being read-only.

I got different results :thinking:
