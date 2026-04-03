From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {wolfssl,vde2}: correct `meta.license`; vde2: switch to Mbed TLS
Date: Fri, 03 Apr 2026 21:55:49 +0000
Message-ID: <504446.c4185370071@nixpkgs.nixlore.dev>
In-Reply-To: <504446@nixpkgs.nixlore.dev>
References: <504446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504446#issuecomment-4185370071
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-504446-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-504446-to-staging-25.11
git switch --create backport-504446-to-staging-25.11
git cherry-pick -x 5c6ab576b399cfe5abfbd8a593a0dee55d8086bf 12a57e93e221311b572a4c54dc19db5a2166f411 217a550db5db52f46ca3ca4d664785430eb43b9e 42c772cf00d3b5064336427973a61f4cb68acde6 3d669a98fb8b35ae8ac4bcdd8c66c4ab0e9cd257
```
