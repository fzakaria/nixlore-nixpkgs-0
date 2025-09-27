From: "kamalmarhubi" <kamalmarhubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Sat, 27 Sep 2025 19:58:04 +0000
Message-ID: <445407.r3275078821@nixpkgs.nixlore.dev>
In-Reply-To: <445407@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#pullrequestreview-3275078821
X-GitHub-Login: kamalmarhubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@auscyber amazing! I also got this + nix-darwin module working, but got lazy about upstreaming. Was about to look into that this weekend and saw your PRs. Thanks for working on this!

One tiny thing in case you're interested: I found out you can use `ditto` instead of `zcat | cpio` for extraction. (I don't remember exactly how I got there, but I think in my initial attempts I was using the wrong cpio and it messed things up on extraction.)

Can't wait for this + https://github.com/nix-darwin/nix-darwin/pull/1595 + the 1.10 release of kanata to come together 🚀
