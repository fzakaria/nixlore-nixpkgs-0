From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.manim: 0.22.0 -> 0.22.1
Date: Tue, 17 Nov 2026 17:06:57 +0000
Message-ID: <580193.c6955135201@nixpkgs.nixlore.dev>
In-Reply-To: <580193@nixpkgs.nixlore.dev>
References: <580193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580193#issuecomment-6955135201
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-580193-to-release-26.05 origin/release-26.05
cd .worktree/backport-580193-to-release-26.05
git switch --create backport-580193-to-release-26.05
git cherry-pick -x fa5c292c50f8cde3b49ca49fdfa0d5eb7fae1efe 5e27925876c852674ad8a4a264d2b10279e7d5ac 4057715508c7ef98a15d3c3ba5b0cbc910f7ec86
```
