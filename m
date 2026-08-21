From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron_{41,42,43}: updates
Date: Fri, 21 Aug 2026 14:06:37 +0000
Message-ID: <554656.c5370888641@nixpkgs.nixlore.dev>
In-Reply-To: <554656@nixpkgs.nixlore.dev>
References: <554656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554656#issuecomment-5370888641
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-554656-to-release-26.05 origin/release-26.05
cd .worktree/backport-554656-to-release-26.05
git switch --create backport-554656-to-release-26.05
git cherry-pick -x 96e99613029766a56474684aff621650461e1b2c 905fb91d9d21a178b715069081b3807ef8564013 1e6dbaaf5cdb5ce6f2df504070067078d769c9f0 12bc6f355a12344649d4529a38347093a9848f0f dc26b5791a493724361058808d439e190f4c30e1 6f59e59a65c9553b24e930d818dc1f43ae3a5020 94040b7892d466c3c791123d3bd3d000ae787272 4a9d9b4cd29831e59b9af199a67d20a7a8e8409c b38e8b1347ea286dd64305f3ec09c81b6420d878
```
