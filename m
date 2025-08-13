From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "treewide: drop usage of nixfmt-rfc-style alias"
Date: Wed, 13 Aug 2025 20:11:53 +0000
Message-ID: <433437.c3185549048@nixpkgs.nixlore.dev>
In-Reply-To: <433437@nixpkgs.nixlore.dev>
References: <433437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433437#issuecomment-3185549048
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Edit: Congratz on that nice green checkmark, @MattSturgeon! Welcome!

Thanks!

> there are also cases of update scripts - and IIRC, these have been changed already.

I'd argue using the alias is _also_ relevant in `nix-shell -p` shebangs, as we don't know which revision of nixpkgs is on the NIX_PATH. It could easily be a stable release or an old revision of unstable; either way we need the `rfc-style` alias for the update script to work as expected.

(Ideally such update scripts would be using `treefmt` from the nixpkgs shell, but that's a wider issue than a simple revert)
