From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.vllm: 0.14.0 -> 0.15.1
Date: Thu, 19 Feb 2026 12:14:05 +0000
Message-ID: <483505.c3926885257@nixpkgs.nixlore.dev>
In-Reply-To: <483505@nixpkgs.nixlore.dev>
References: <483505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483505#issuecomment-3926885257
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-483505-to-release-25.11 origin/release-25.11
cd .worktree/backport-483505-to-release-25.11
git switch --create backport-483505-to-release-25.11
git cherry-pick -x a1fe3d6f7e61ae658f7626f0176210e716f53631 715481ee1c4b46027087deff497d408e1111091b 315eefb91376ddd12e6de869997c728c478faca5 3dc1661ab4803bac458f65bbb5faac54a578c52b 80282ca350ec642a06fdba485d51390164b51704
```
