From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] nezha{,-agent,-theme-admin,-theme-user}: v2
Date: Tue, 10 Mar 2026 07:11:34 +0000
Message-ID: <497884.c4029202708@nixpkgs.nixlore.dev>
In-Reply-To: <497884@nixpkgs.nixlore.dev>
References: <497884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497884#issuecomment-4029202708
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-497884-to-release-25.11 origin/release-25.11
cd .worktree/backport-497884-to-release-25.11
git switch --create backport-497884-to-release-25.11
git cherry-pick -x ff0e24dcf1b6df29554b4f19687b63add481d7c7 a3cbb0c9207e5795cd982ebdcafa42d1b0a73fa4 a62d43e3bc6e81f55436aa464c4f30957bd5f7e4 4b4db3476a837fc135e73fa83ce99d00f3e47ce6
```
