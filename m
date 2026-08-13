From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Thu, 13 Aug 2026 01:44:47 +0000
Message-ID: <524484.r4922425113@nixpkgs.nixlore.dev>
In-Reply-To: <524484@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#pullrequestreview-4922425113
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is very cool. Thank you!

To your question on whether this could be made the default `mlx`. I think we should keep both versions in the tree, but consuming packages should be able to pick preferred derivation through arguments or as a matter of policy. But regardless, I think we can discuss this separately from this PR which is clearly of significant benefit to Darwin users.

Before this going in, I would like to see the following improved: 1) testing story 2) automated version updates 2) forcing matching versions for `metal` and `bin` to avoid ABI incompatibilities.

Again, thanks for the contribution. Let's get it in.
