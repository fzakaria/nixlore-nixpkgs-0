From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Mon, 25 Aug 2025 08:24:28 +0000
Message-ID: <427145.c3219304799@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3219304799
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To pick up on this again. I didn’t even know about the shellcheck/pandoc problem. How big is it? I thought we need to merge into staging because of the platforms which we don’t build for on our branch.

I think judging by what everyone else does in nixpkgs merging a bit rebuild like we do into staging is the right way. Question is whether we can do it in a way that is practical.

The core problem is when master and staging have diverged in a way that we can’t have haskell-updates in a state which evals based on both?
