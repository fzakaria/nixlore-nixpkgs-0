From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport release-26.05] Backport CI changes from #567371
Date: Mon, 28 Sep 2026 13:24:48 +0000
Message-ID: <567855.c5870769607@nixpkgs.nixlore.dev>
In-Reply-To: <567855@nixpkgs.nixlore.dev>
References: <567855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567855#issuecomment-5870769607
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reworded the backport as a _partial_ cherry-pick (not-cherry-picked-because), and changed the scope to `ci` to comply with https://github.com/NixOS/nixpkgs/blob/14a1c726fbe362297032db28a4ad23fcf9daa01d/ci/github-script/lint-commits.ts#L118-L122

The `doc:` prefix was tripping up the lint because all changes to `doc/` were omitted, and I suppose the backport is substantively different enough to not mark it as a normal cherry-pick.
