From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: 0.15.0 -> 0.16.0; yt-dlp: 2026.07.04 -> 2026.08.19
Date: Thu, 20 Aug 2026 17:21:52 +0000
Message-ID: <554482.c5359341071@nixpkgs.nixlore.dev>
In-Reply-To: <554482@nixpkgs.nixlore.dev>
References: <554482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554482#issuecomment-5359341071
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-554482-to-release-26.05 origin/release-26.05
cd .worktree/backport-554482-to-release-26.05
git switch --create backport-554482-to-release-26.05
git cherry-pick -x 6b7d409df97e10ad131efc77ddb7163e53b8f6f0 cc83ff3525f0af9d0b9099a4103745453648a39f c8979daa0e6106feacf297e75128ee7bd630fc0c
```
