From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: de-duplicate git sources by selector
Date: Tue, 24 Mar 2026 10:27:17 +0000
Message-ID: <501979.r3997994395@nixpkgs.nixlore.dev>
In-Reply-To: <501979@nixpkgs.nixlore.dev>
References: <501979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501979#pullrequestreview-3997994395
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I applied this commit on top of `nixos-unstable-small` (`6c9a78c09ff4d6c21d0319114873508a6ec01655`) and built an ISO with COSMIC. I performed the usual testing (that is done when I bump packages) by booting in the ISO and nothing seemed broken there.

I also ran the `nixosTests.cosmic*` tests.
ALL tests PASS (4/4).

The ISO is on the nix-community x86 builder `build01` if anyone wants to verify, at path `/nix/store/07c989d20qbywbm4nfa8cmfw57ijvi7f-nixos-cosmic-26.05pre56789.gfedcba-x86_64-linux.iso/iso/nixos-cosmic-26.05pre56789.gfedcba-x86_64-linux.iso`.

Reviewed-by: thefossguy <thefossguy@users.noreply.github.com>
