From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] virtualbox: 7.1.12 -> 7.2.0
Date: Fri, 05 Sep 2025 06:07:04 +0000
Message-ID: <435491.c3257176578@nixpkgs.nixlore.dev>
In-Reply-To: <435491@nixpkgs.nixlore.dev>
References: <435491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435491#issuecomment-3257176578
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435491-to-release-25.05 origin/release-25.05
cd .worktree/backport-435491-to-release-25.05
git switch --create backport-435491-to-release-25.05
git cherry-pick -x efe2c2f5d3353ca11e12c894b74e7e0726cd24a3 80df59d3793d8f834f872ec2b28ed8345da5694f ed44b0d060de193f6685adf5d43171f30e92c48c 28c349266fbfe7e9b25c3dd1d3d38e6e025fb1ec 769479a610392252c368d9d8466b9182d8c17d0b
```
