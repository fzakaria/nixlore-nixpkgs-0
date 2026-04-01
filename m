From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-esr-bin-unwrapped: 140.8.1esr -> 140.9.0esr
Date: Wed, 01 Apr 2026 15:09:47 +0000
Message-ID: <505273.c4170773993@nixpkgs.nixlore.dev>
In-Reply-To: <505273@nixpkgs.nixlore.dev>
References: <505273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505273#issuecomment-4170773993
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-505273-to-release-25.11 origin/release-25.11
cd .worktree/backport-505273-to-release-25.11
git switch --create backport-505273-to-release-25.11
git cherry-pick -x b2722bec3ef3c65b48e3dd69a413ffc4f402ae4d
```
