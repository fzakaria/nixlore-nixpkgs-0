From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: switch location of rules to be removed to `/run`
Date: Mon, 07 Sep 2026 07:23:39 +0000
Message-ID: <551381.r5129141735@nixpkgs.nixlore.dev>
In-Reply-To: <551381@nixpkgs.nixlore.dev>
References: <551381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551381#pullrequestreview-5129141735
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built a wide variety of tests that depend on nftables, this seems good 👍

It should maybe be mentioned in the release notes though, searching for the path around github makes me believe there are a few people around who have made sandboxing passthroughs and whatnot for this path. Not sure if that's for `deletions.nft` or if they have configured the state directory to store other things.

Reviewed-by: h7x4 <h7x4@users.noreply.github.com>
