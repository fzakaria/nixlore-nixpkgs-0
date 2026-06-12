From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-tools: 1.38.3 -> 1.38.5
Date: Fri, 12 Jun 2026 17:58:25 +0000
Message-ID: <530263.c4693911908@nixpkgs.nixlore.dev>
In-Reply-To: <530263@nixpkgs.nixlore.dev>
References: <530263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530263#issuecomment-4693911908
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-530263-to-release-25.11 origin/release-25.11
cd .worktree/backport-530263-to-release-25.11
git switch --create backport-530263-to-release-25.11
git cherry-pick -x 0af0d9f6fb5223b845bcf8ffaf5fbd8f94140b65 35d470e4c2958a20326c6f27707aeeca3d58c7e1
```
