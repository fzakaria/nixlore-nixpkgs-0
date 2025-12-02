From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_5: 5.2.8 -> 5.2.9
Date: Tue, 02 Dec 2025 21:52:31 +0000
Message-ID: <467187.c3604119944@nixpkgs.nixlore.dev>
In-Reply-To: <467187@nixpkgs.nixlore.dev>
References: <467187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467187#issuecomment-3604119944
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-467187-to-release-25.05 origin/release-25.05
cd .worktree/backport-467187-to-release-25.05
git switch --create backport-467187-to-release-25.05
git cherry-pick -x 17c7cd3fff9bf6b9aec76cd261fa2dc0e0cda393
```
