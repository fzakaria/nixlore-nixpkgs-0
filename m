From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fix a few packages with high reverse dependencies
Date: Sun, 08 Mar 2026 22:14:54 +0000
Message-ID: <497811.c4020131550@nixpkgs.nixlore.dev>
In-Reply-To: <497811@nixpkgs.nixlore.dev>
References: <497811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497811#issuecomment-4020131550
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, the latest version of cassava is deprecated, that may trip up hackage2nix, I'll look into it, though I'm surprised since I was able to regenerate the package set on haskell-updates itself.
