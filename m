From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix cross-build failure by disabling s3-aws-auth
Date: Sun, 07 Dec 2025 07:13:45 +0000
Message-ID: <468205.c3621766140@nixpkgs.nixlore.dev>
In-Reply-To: <468205@nixpkgs.nixlore.dev>
References: <468205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468205#issuecomment-3621766140
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge broke `devenv` dependencies and thus is blocking the `nixpkgs-unstable` channel.  It's somewhat mentioned in the issue above from @andrew-isakov but not explicitly really and it got closed without fixing the blocker.

Example build on Hydra: https://hydra.nixos.org/build/315945567  (yes, I can reproduce it easily)

/cc devenv -related maintainers: @domenkozar @sandydoo @roberth (half-guessing)
