From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxr-loader: 1.1.50 -> 1.1.51
Date: Wed, 03 Sep 2025 01:18:13 +0000
Message-ID: <438116.c3247339379@nixpkgs.nixlore.dev>
In-Reply-To: <438116@nixpkgs.nixlore.dev>
References: <438116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438116#issuecomment-3247339379
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to android-translation-layer being unfree it isn't on hydra.

Building on a local checkout of nixos-unstable-small (`commit 549bb173b0aea5dc66da4d9443710e08f9cb5556 (HEAD -> main, origin/nixos-unstable-small)`) with `env NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#android-translation-layer`
