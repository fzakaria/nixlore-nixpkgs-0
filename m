From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencc: patch CVE-2025-15536
Date: Thu, 22 Jan 2026 16:41:57 +0000
Message-ID: <482221.c3785420738@nixpkgs.nixlore.dev>
In-Reply-To: <482221@nixpkgs.nixlore.dev>
References: <482221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482221#issuecomment-3785420738
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-482221-to-release-25.11 origin/release-25.11
cd .worktree/backport-482221-to-release-25.11
git switch --create backport-482221-to-release-25.11
git cherry-pick -x 381dfe4525aef3c913d092bcac7534e95469cde8
```
