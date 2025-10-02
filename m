From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-{devedition,beta}-unwrapped: 144.0b4 -> 144.0b6
Date: Thu, 02 Oct 2025 21:52:35 +0000
Message-ID: <446944.c3363342861@nixpkgs.nixlore.dev>
In-Reply-To: <446944@nixpkgs.nixlore.dev>
References: <446944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446944#issuecomment-3363342861
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-446944-to-release-25.05 origin/release-25.05
cd .worktree/backport-446944-to-release-25.05
git switch --create backport-446944-to-release-25.05
git cherry-pick -x b4a263d74ea20e2098d8724cad1d5201b2522079 065e7dd7cdd96c0757a32bb5d8cb82e8b6222349
```
