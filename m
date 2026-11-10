From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: minor updates
Date: Tue, 10 Nov 2026 11:16:11 +0000
Message-ID: <586000.c6765906409@nixpkgs.nixlore.dev>
In-Reply-To: <586000@nixpkgs.nixlore.dev>
References: <586000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586000#issuecomment-6765906409
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-586000-to-release-26.05 origin/release-26.05
cd .worktree/backport-586000-to-release-26.05
git switch --create backport-586000-to-release-26.05
git cherry-pick -x 6ff3dc26d9899433ec75a4648cebe9b2b8c56348 77401827081d715a995487b39f4048ce7bafa9d6 3f946f4023237af0c3a9bb773918340b4aaf8628 a9e16966117a40a911a01e898914b11c172b593a ec13fe57228c8f3af60c36e5e5a40dfcfe816d3a 3e65054fc79943b92f1fe18ebc540cdf4ffbe201
```
