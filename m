From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_20
Date: Mon, 01 Dec 2025 00:07:42 +0000
Message-ID: <466605.c3593953341@nixpkgs.nixlore.dev>
In-Reply-To: <466605@nixpkgs.nixlore.dev>
References: <466605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466605#issuecomment-3593953341
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Since 2.30, nix builds in `/nix/var/nix/builds` by default](https://nix.dev/manual/nix/2.30/release-notes/rl-2.30#backward-incompatible-changes-and-deprecations) (unless you've changed your state or build directories). You could try mounting a tmpfs here to see if it fixes the issue you're seeing.
