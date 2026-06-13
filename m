From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl_4_0: 4.0.0 -> 4.0.1; openssl_3_5: 3.5.6 -> 3.5.7; openssl_3: 3.0.20 -> 3.0.21
Date: Sat, 13 Jun 2026 07:50:06 +0000
Message-ID: <530955.c4697913909@nixpkgs.nixlore.dev>
In-Reply-To: <530955@nixpkgs.nixlore.dev>
References: <530955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530955#issuecomment-4697913909
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-530955-to-release-25.11 origin/release-25.11
cd .worktree/backport-530955-to-release-25.11
git switch --create backport-530955-to-release-25.11
git cherry-pick -x 3ec7a2b08845e07be27bbd5b6fbdacaeef14c734 cd221fe379a37ab65f06e3cc63c672b3f3762d5c 66c77575f3a223840119f303ae7bfb9035316480
```
