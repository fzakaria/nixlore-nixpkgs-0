From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linux: remove 6.16 & 5.4; update linux_rt; fix build for <6.6
Date: Wed, 22 Oct 2025 15:09:03 +0000
Message-ID: <454552.c3432903268@nixpkgs.nixlore.dev>
In-Reply-To: <454552@nixpkgs.nixlore.dev>
References: <454552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454552#issuecomment-3432903268
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-454552-to-release-25.05 origin/release-25.05
cd .worktree/backport-454552-to-release-25.05
git switch --create backport-454552-to-release-25.05
git cherry-pick -x 4a8ef0e0cf75aaf5e65d726a1e87de833d2fd951 91eb7cd17eb54b567c14e75a490ba8bc4b3ae5a5 204eebe13471d96080918f515c9f708a97043f11 4e9fde93420a279e56486d950b725c36dc662732 df3ea7bfcd12f89912c22d42cf6e32b5fba1ae22 a943d89fb0228aced3f9007fe8cbf605001c38ba bc693cf4b9083d97d49f4b398fe454e177ab6776
```
