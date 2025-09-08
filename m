From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvpn
Date: Mon, 08 Sep 2025 00:14:11 +0000
Message-ID: <439299.c3264183969@nixpkgs.nixlore.dev>
In-Reply-To: <439299@nixpkgs.nixlore.dev>
References: <439299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439299#issuecomment-3264183969
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you’re getting any different derivation than Hydra does for the same Nixpkgs input, then you’ll need to figure out why that is the case first. Try using `nix-diff` on both derivations? (That is, grab a Nixpkgs checkout, build OpenVPN, and then pin your system to that same revision, and diff the resulting derivations.)

i think nixos-unstable is just borked ATM. tons of issues have been getting opened about build failures and cache misses that don't happen on master or nixpkgs-unstable.

pretty sure that's just on darwin, but there might be issues on linux.
