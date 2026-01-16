From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove optional builtins prefixes from prelude functions
Date: Fri, 16 Jan 2026 15:14:03 +0000
Message-ID: <447403.c3760509654@nixpkgs.nixlore.dev>
In-Reply-To: <447403@nixpkgs.nixlore.dev>
References: <447403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447403#issuecomment-3760509654
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This needs to be backported or else other backports are going to be difficult.

Good point. This applies equally to the other PRs in this series:

1. https://github.com/NixOS/nixpkgs/pull/447401
2. https://github.com/NixOS/nixpkgs/pull/447402
3. https://github.com/NixOS/nixpkgs/pull/447404
4. https://github.com/NixOS/nixpkgs/pull/444432

We asked for the initial PRs to be split for easier review, however I'm fine to review a single backport.

> Can you create a new PR for the release-25.11 branch, please? (I presume since it's auto-generated that it might be easier to do it that way than to cherry-pick and resolve conflicts.)

If the backport is made of 5 commits (freshly generated, but still tagged with `(cherry picked from commit ...)`), then CI will be able to higlight the difference with the original commits from master, aiding review.
