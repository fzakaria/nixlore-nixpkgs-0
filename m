From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm_1_9: mark as unsupported; kanidm_1_10: mark as unsupported
Date: Fri, 02 Oct 2026 12:31:43 +0000
Message-ID: <569179.c5952385300@nixpkgs.nixlore.dev>
In-Reply-To: <569179@nixpkgs.nixlore.dev>
References: <569179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569179#issuecomment-5952385300
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-569179-to-release-26.05 origin/release-26.05
cd .worktree/backport-569179-to-release-26.05
git switch --create backport-569179-to-release-26.05
git cherry-pick -x 88ba7772cb0de2ebb6908a626868253f2e0e6703 e87f344c7d9eee5f9d70ffdb9a08bc24be289865
```
