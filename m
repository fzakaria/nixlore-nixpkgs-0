From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pydantic: 2.13.4 -> 2.14.4
Date: Mon, 23 Nov 2026 02:46:19 +0000
Message-ID: <585214.c7090199450@nixpkgs.nixlore.dev>
In-Reply-To: <585214@nixpkgs.nixlore.dev>
References: <585214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585214#issuecomment-7090199450
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-585214-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-585214-to-staging-26.05
git switch --create backport-585214-to-staging-26.05
git cherry-pick -x 00dcd05cda179b767df7db9aa9e692dc71bc39f6 6c10a2529bee9ab9702623d5f1d02cc213dead50 c19f5686e94c7570cda5c4b45db86ce75df54242 79dcf6e690b6d09cc436ad600169b1013396ac64
```
