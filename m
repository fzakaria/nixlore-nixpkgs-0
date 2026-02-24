From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.35.3 -> 1.35.4, vaultwarden.webvault: 2026.1.0+0 -> 2026.1.1+0
Date: Tue, 24 Feb 2026 17:26:48 +0000
Message-ID: <493483.c3953625399@nixpkgs.nixlore.dev>
In-Reply-To: <493483@nixpkgs.nixlore.dev>
References: <493483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493483#issuecomment-3953625399
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-493483-to-release-25.11 origin/release-25.11
cd .worktree/backport-493483-to-release-25.11
git switch --create backport-493483-to-release-25.11
git cherry-pick -x 356d0407b79bc946467670f4a4b0454d29ddca1c b6a5bcc79226435bf59d02bbf04bafe700aca8f9
```
