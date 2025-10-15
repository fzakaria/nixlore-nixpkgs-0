From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii-data-importer: 1.8.2 -> 1.8.4
Date: Wed, 15 Oct 2025 09:44:38 +0000
Message-ID: <452055.c3405522296@nixpkgs.nixlore.dev>
In-Reply-To: <452055@nixpkgs.nixlore.dev>
References: <452055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452055#issuecomment-3405522296
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-452055-to-release-25.05 origin/release-25.05
cd .worktree/backport-452055-to-release-25.05
git switch --create backport-452055-to-release-25.05
git cherry-pick -x d6c630f2bbac2486fcef6f2f781ee586a57adc99
```
