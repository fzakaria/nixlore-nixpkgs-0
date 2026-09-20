From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-09-18, pdfjs: init at 6.3.289, skia: 144-unstable-2025-12-02 -> 148-unstable-2026-04-14
Date: Sun, 20 Sep 2026 09:47:41 +0000
Message-ID: <562350.c5749041864@nixpkgs.nixlore.dev>
In-Reply-To: <562350@nixpkgs.nixlore.dev>
References: <562350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562350#issuecomment-5749041864
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-562350-to-release-26.05 origin/release-26.05
cd .worktree/backport-562350-to-release-26.05
git switch --create backport-562350-to-release-26.05
git cherry-pick -x 19dfffa7e281287e00d8fe017a045174f1bb19d4 954825b9a2eccfc54062b20c2d2f676c434cf4ef 513544617d8a640707e7e61d3ad49dd591f2ad06 e5b3b479a0c9a041c001d4e057b1b68f22bfb9b3
```
