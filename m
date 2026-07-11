From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: add override for web version
Date: Sat, 11 Jul 2026 13:42:23 +0000
Message-ID: <539062.c4946255456@nixpkgs.nixlore.dev>
In-Reply-To: <539062@nixpkgs.nixlore.dev>
References: <539062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539062#issuecomment-4946255456
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> building '/nix/store/anmws7fdc08hj5kwl4i6fh8wl2fcazpf-nixpkgs-vet.drv'...
> - Attribute `pkgs.feishin-web` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.

Has to be set true for the parent package as i understand
