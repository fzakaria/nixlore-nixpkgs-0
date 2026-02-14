From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kitsas: 5.9 -> 5.11.1, modernize
Date: Sat, 14 Feb 2026 01:14:32 +0000
Message-ID: <473836.c3900370335@nixpkgs.nixlore.dev>
In-Reply-To: <473836@nixpkgs.nixlore.dev>
References: <473836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473836#issuecomment-3900370335
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-473836-to-release-25.11 origin/release-25.11
cd .worktree/backport-473836-to-release-25.11
git switch --create backport-473836-to-release-25.11
git cherry-pick -x 24d56afa7b281db85f94dba3451040cb377a6ae5 c79dc4af55933a16a637b3c2342ae5fdfb529e04 b3d3c272a119499c389138416c80ad325eac5b26 1477fb725343db5d67316abfda90eae9218b3ad5 21131714b142e86b5fab72d4cd061d29fd3489b2
```
