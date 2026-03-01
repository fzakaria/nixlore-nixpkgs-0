From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/binfmt: Avoid adding to extra-sandbox-paths with fixBinary
Date: Sun, 01 Mar 2026 03:11:35 +0000
Message-ID: <494593.c3978953380@nixpkgs.nixlore.dev>
In-Reply-To: <494593@nixpkgs.nixlore.dev>
References: <494593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494593#issuecomment-3978953380
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: dynamic vs static emulators, I will concede that dynamically linked emulators should be avoided *for chroot-like use cases*, so including emulated containers, emulated-native Nix builds. For non-chroot use cases dynamically linked emulators work well.

In particular, the `/nix/store` arrangement avoids having to chroot in many cases as well.
