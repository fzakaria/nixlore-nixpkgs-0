From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: 4.28 -> 4.29
Date: Sun, 29 Mar 2026 16:26:45 +0000
Message-ID: <504437.c4150496691@nixpkgs.nixlore.dev>
In-Reply-To: <504437@nixpkgs.nixlore.dev>
References: <504437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504437#issuecomment-4150496691
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nadja-y if you want to, I can also update regularly your decoupled package. I am subscribed to Lean4's releases, and can usually update the nix part within a couple of hours after the release. I guess the difference would be that, while updating your repository, one also needs to update mathlib & al, and check that they still work properly, right?

Also, I don't know how to add tests to the `lean4` package but I guess this would be a good thing to do.  I have a mini test suite on my computer that I use to quickly check that the new version works sanely, but it is far from being comprehensive, and it would be better if it were integrated in nix.  Do you know how to do it/have references or documentation on that, that I could read?
