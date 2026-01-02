From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.torchao, python3Packages.torchtune: disable tests that fail on darwin, adopt
Date: Fri, 02 Jan 2026 23:00:27 +0000
Message-ID: <471546.c3706433971@nixpkgs.nixlore.dev>
In-Reply-To: <471546@nixpkgs.nixlore.dev>
References: <471546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471546#issuecomment-3706433971
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471546-to-release-25.11 origin/release-25.11
cd .worktree/backport-471546-to-release-25.11
git switch --create backport-471546-to-release-25.11
git cherry-pick -x 4ea3b99591a053ef0dcb8e51234c74a4a8416d9c 31b3f2a72cb0da09ae3bb793a18e2bf520cdf7c4 900597719ea94aa8ce13fbdc5688e49986cb4f8b afdf13c128f80879a366af442ddb998e759d5aad a076e468b1d3ada7fd40eb14fa45360183e88475 dd81525292dfa6fb5646285e17edc552402295ff 5f095d936ef8fc235590f0194a464725f567dc7f 0aaf28fa51e7e3dcee3c5853047df36f100532c8
```
