From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: out-of-cycle minor releases
Date: Tue, 03 Mar 2026 20:54:35 +0000
Message-ID: <496297.c3993482847@nixpkgs.nixlore.dev>
In-Reply-To: <496297@nixpkgs.nixlore.dev>
References: <496297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496297#issuecomment-3993482847
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-496297-to-release-25.11 origin/release-25.11
cd .worktree/backport-496297-to-release-25.11
git switch --create backport-496297-to-release-25.11
git cherry-pick -x 8b20770fadf3792067fde97315cd18f5feba6dab 3fae1f6ec6cfb7138cbf08c5a652b55ad547a3e6 49a23f1c46c7b64872d8935f2743bb5bdd27582b 683a26d435a77a68b99538f438ecedf3ef5de528 38e3bfd71b104d00dbc7159340294a20534cd624
```
