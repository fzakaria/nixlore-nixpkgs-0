From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] curlMinimal: 8.20.0 -> 8.21.0
Date: Fri, 26 Jun 2026 19:26:18 +0000
Message-ID: <534906.c4812763827@nixpkgs.nixlore.dev>
In-Reply-To: <534906@nixpkgs.nixlore.dev>
References: <534906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534906#issuecomment-4812763827
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-534906-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-534906-to-staging-26.05
git switch --create backport-534906-to-staging-26.05
git cherry-pick -x 940ca9b84b0a7b066ee8179dce01fbe03367ab46 ce113a1be55206fbb91c1969cb82f615d4dfc7ff 200ea92beda611794cfea33cfe23b314fab66d00 339d13830e1ef7c50d1a856e1e706b71881f4f69 d97307b76f4898528c59c895e86412d9607a9436
```
