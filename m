From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kanidm_1_7: init at 1.7.1
Date: Wed, 06 Aug 2025 18:55:41 +0000
Message-ID: <430205.c3161246135@nixpkgs.nixlore.dev>
In-Reply-To: <430205@nixpkgs.nixlore.dev>
References: <430205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430205#issuecomment-3161246135
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-430205-to-release-25.05 origin/release-25.05
cd .worktree/backport-430205-to-release-25.05
git switch --create backport-430205-to-release-25.05
git cherry-pick -x 9d78192fbfa58a939898db27dfcd9d6941393099 8dca13f41473c44054ad10965331424fe8d7d290 9b6cad46ea7f139329bc067a1abfc7772b841557 48aeb444ad8f37ed1f303519e37a29aa72cc0063
```
