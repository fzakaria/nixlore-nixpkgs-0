From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME update 2026-01-27
Date: Sat, 31 Jan 2026 14:22:58 +0000
Message-ID: <484316.c3828613981@nixpkgs.nixlore.dev>
In-Reply-To: <484316@nixpkgs.nixlore.dev>
References: <484316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484316#issuecomment-3828613981
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-484316-to-release-25.11 origin/release-25.11
cd .worktree/backport-484316-to-release-25.11
git switch --create backport-484316-to-release-25.11
git cherry-pick -x 0cca0feb094f3019b46c419b2c6d48d67beca233 33d49d89185c0cfd2ef7f66f7aae2c86ea5832da fb39dd05d6c973e9f9a4c7ef50c7b00379e76920 2e4265618bd6af7c1665b998e009bc9a4ed1b21a 808164c10c7308624b2505b791c535542f98c0d5
```
