From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: coerced testScript merging
Date: Mon, 24 Aug 2026 17:14:12 +0000
Message-ID: <556124.c5398725778@nixpkgs.nixlore.dev>
In-Reply-To: <556124@nixpkgs.nixlore.dev>
References: <556124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556124#issuecomment-5398725778
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM from skimming over it, but be sure to evaluate all the existing NixOS tests to make sure the derivations are still the same.

Is there an easy way to do this for _all_ tests? I only checked `.#nixosTests.nix-serve`--which is why I targeted the master branch (drv is unchanged)
