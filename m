From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafanaPlugins.grafana-sentry-datasource: init at 2.2.1
Date: Thu, 28 Aug 2025 15:37:17 +0000
Message-ID: <435972.c3234008832@nixpkgs.nixlore.dev>
In-Reply-To: <435972@nixpkgs.nixlore.dev>
References: <435972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435972#issuecomment-3234008832
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435972-to-release-25.05 origin/release-25.05
cd .worktree/backport-435972-to-release-25.05
git switch --create backport-435972-to-release-25.05
git cherry-pick -x 599d4d890c237883d23dd31018aa801eb471b477 d70cd3cde64a21e86b85603b3eff784e9d9ec351
```
