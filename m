From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] discourse: 2026.9.1 -> 2026.10.2
Date: Sat, 21 Nov 2026 21:25:29 +0000
Message-ID: <580608.c7069464124@nixpkgs.nixlore.dev>
In-Reply-To: <580608@nixpkgs.nixlore.dev>
References: <580608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580608#issuecomment-7069464124
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-580608-to-release-26.05 origin/release-26.05
cd .worktree/backport-580608-to-release-26.05
git switch --create backport-580608-to-release-26.05
git cherry-pick -x 845520ce805c062d4819f1593d36ba0b63c6b328 1639aeb2ebc9293e96bb8222df5649c4a276438f e356c865ba49d78942c31e0327b63a202a01c55e 2b389ba7284d11383a52570502031e66ee7806c6
```
