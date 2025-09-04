From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Thu, 04 Sep 2025 16:00:41 +0000
Message-ID: <437208.c3254413060@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3254413060
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To join in with this naming bikeshed: I'm convinced by @wolfgangwalther's argument that the proposed branch is _fundamentally_ about doing kernel updates. Batching changes to be merged _with_ those updates into master sounds like a secondary use of the branch.

Even when considering that other unrelated changes get bundled into the branch, the core defining feature of the branch is that it is where kernel updates happen. The branch being named for its core defining feature shouldn't mean it can't _also_ be used for other secondary purposes; especially if that's explicitly documented.

I also feel like `staging` and `staging-next`[^1] are _already_ vague and confusing enough, without adding something like `staging-nixos` into the mix. On another note, it is similar to how many users get confused by us having both `nixpkgs-unstable` and `nixos-unstable` (and `nixos-unstable-small`) channels. I'm against adding additional vaguely named branches whose name can mean whatever we want to interpret it to mean.

[^1]: from the name alone, without referencing documentation, `staging-next` could mean either the next round of changes to go into `staging` _or_ the next revision of `staging` to go into `master`.
