From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/commits: fix formatting of diffs
Date: Sun, 20 Jul 2025 19:26:41 +0000
Message-ID: <426941.r3036138938@nixpkgs.nixlore.dev>
In-Reply-To: <426941@nixpkgs.nixlore.dev>
References: <426941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426941#pullrequestreview-3036138938
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

It is still feasible that the diff contains a matching `` ` `` fence, but it should be so unlikely that it isn't worth handling that edge-case.

IIUC it is only an issue if there is an unindented fence of the exact same length. If there is a shorter or longer fence, or the fence is indented, then GFM _should_ ignore it.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
