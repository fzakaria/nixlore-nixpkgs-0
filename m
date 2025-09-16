From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Tue, 16 Sep 2025 15:05:22 +0000
Message-ID: <440410.c3299197250@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3299197250
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to restrict the removals to what's necessary to make progress on other fronts for now. We are making a ton of big changes at relatively fast pace. A lot of these changes are stuck in staging or, even worse, haskell-updates, so we don't really have any indication on how it impacts downstream.

It would probably be nice to do these removals before 25.11 branch-off (where possible).

I assumed this PR only impacts https://github.com/NixOS/nixpkgs/pull/440976, so I concluded that we can wait with both for a bit. But this may not be accurate?
