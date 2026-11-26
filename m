From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] jetbrains.*: update all IDEs (CVE-2026-114938)
Date: Thu, 26 Nov 2026 13:34:05 +0000
Message-ID: <593063.c7193529835@nixpkgs.nixlore.dev>
In-Reply-To: <593063@nixpkgs.nixlore.dev>
References: <593063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593063#issuecomment-7193529835
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-593063-to-release-26.05 origin/release-26.05
cd .worktree/backport-593063-to-release-26.05
git switch --create backport-593063-to-release-26.05
git cherry-pick -x 88f6572daca0520dc0e222fc69a6b90bd86a3b02 cd53111f8c76b599a3f9da64142e7890829eaab7 c7f7ff8ba6a377dad1291037da0463ee86291a23 05f448ac08d29960018a1a6262d5cc8a92c69094 aede268e5d440521eb75f5bad620de96fe072663 533619f154966a9e6a4133ba28f84827583b3a33 f9666047b18f2794bb7e3c99a219cd9827a81e7b 7f19ddacbbddf38ef6ed5f068b1c1acd59de8bb0 bcdca5c5e39b833c459d477908d438ab89c0ce4f 8261e8d7f16866a59d2649e9b6aa64e81bbbd409 a3c2ab6afead7c717a3798e03c96878de54c6e72 80fed5688efe79ababaa4461a84e41e5c8ede452 7980364777b41dad5430ede6fd72a120def6b785
```
