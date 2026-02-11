From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initrd: unsafeDiscardReferences.out = true
Date: Wed, 11 Feb 2026 06:28:21 +0000
Message-ID: <489274.c3882569129@nixpkgs.nixlore.dev>
In-Reply-To: <489274@nixpkgs.nixlore.dev>
References: <489274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489274#issuecomment-3882569129
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the motivation for splitting up the steps into the normal phases? This opens up the amount of backward compat this derivation would need to try and maintain, as opposed to just using `buildCommand` like `runCommand` does. Plus, the initrd isn't usually something that is overridden like in an overlay where `post`/`pre` phase attributes get added.

Done. At first, I just followed the structure of [repart-image.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/image/repart-image.nix).
