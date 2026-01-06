From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Tue, 06 Jan 2026 08:25:50 +0000
Message-ID: <475922.r3629901415@nixpkgs.nixlore.dev>
In-Reply-To: <475922@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#pullrequestreview-3629901415
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I did not review the actual patches, just some high level comments.

> Can you reproduce this failure with `regenerate-hackage-packages.sh` / `regenerate-transitive-broken-packages.sh`, or is this an issue on my end?

No, the script works fine for me.

Please make sure to run the script on each commit that changes hackage-packages and not run it only in a separate commit later on. The same goes for the formatting - this should not be a separate commit, but included in each commit already. Finally, the merge commits should go away.

Please rebase your branch to sort this out, so that you end up with only two commits: geojson and reanimate(-svg), or maybe 3, if the latter can be split cleanly into two commits for reanimate and reanimate-svg.
