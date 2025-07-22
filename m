From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: Add warning when Rust JSON format is used
Date: Tue, 22 Jul 2025 18:20:20 +0000
Message-ID: <427521.c3104222715@nixpkgs.nixlore.dev>
In-Reply-To: <427521@nixpkgs.nixlore.dev>
References: <427521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427521#issuecomment-3104222715
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*If* we had a way to indicate "I accept that I am doing unstable things", then we could make this warning actionable. But if we don't want to create such a mechanism just for this one warning, then I don't think we should bother doing this.

I am personally not to worried about Rust having so-and-so unstable feature. Not because I think the things won't actually change, but because I don't care if they do. Nix makes it so easy to pin versions of things, instability can be mostly deal with on ones own terms --- there aren't so much "rug pull" situations of the sort that happens when a dependency is forced upgraded behind your back. Also, as a practical matter, I think anyone using this feature is going to be doing a ton of other unstable stuff, so I don't think this is going to be load-bearing as to whether they cross the unstable Rubicon or not.
