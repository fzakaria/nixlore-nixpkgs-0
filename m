From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] lib.attrsets.concatMapAttrs: rewrite for efficiency
Date: Tue, 23 Jun 2026 16:41:36 +0000
Message-ID: <534623.c4781407673@nixpkgs.nixlore.dev>
In-Reply-To: <534623@nixpkgs.nixlore.dev>
References: <534623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534623#issuecomment-4781407673
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll wait and see how the bot reacts, in case we've found an edge case in the labeling.

Nevermind, your comment will not be picked up by the merge bot because your @NixOS/nixpkgs-merge-bot command isn't on its own line: https://github.com/NixOS/nixpkgs/blob/6f5e2d2ea55618c5197ce40e346f205c35d2213e/ci/github-script/merge.js#L93-L101
