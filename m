From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Sun, 21 Jun 2026 01:39:15 +0000
Message-ID: <533769.c4760569859@nixpkgs.nixlore.dev>
In-Reply-To: <533769@nixpkgs.nixlore.dev>
References: <533769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533769#issuecomment-4760569859
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to do this with "green" CI we'll need to backport https://github.com/NixOS/nixpkgs/pull/465059 in a separate PR, as our "compare eval for pinned.json bumps" feature needs to be able to apply the relevant commit directly to the base branch:
https://github.com/NixOS/nixpkgs/actions/runs/27889747623/job/82531197194?pr=533769#step:4:264

At that point we won't need a manual backport anyway, so I'll open two bot-backport PRs instead.
