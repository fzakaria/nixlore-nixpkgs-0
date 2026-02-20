From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wordpressPackages.plugins.hcaptcha-for-forms-an?= =?utf-8?q?d-more:_CVE-2026-25315=E2=80=A6?=
Date: Fri, 20 Feb 2026 12:15:31 +0000
Message-ID: <492405.c3933817216@nixpkgs.nixlore.dev>
In-Reply-To: <492405@nixpkgs.nixlore.dev>
References: <492405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492405#issuecomment-3933817216
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-492405-to-release-25.11 origin/release-25.11
cd .worktree/backport-492405-to-release-25.11
git switch --create backport-492405-to-release-25.11
git cherry-pick -x 6a52f49b9ef26ec1ea29710435eab67df0f6aa40
```
