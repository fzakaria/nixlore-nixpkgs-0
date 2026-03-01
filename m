From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Shuffledns: added massdns as a runtime dependency
Date: Sun, 01 Mar 2026 11:02:21 +0000
Message-ID: <492327.c3979752138@nixpkgs.nixlore.dev>
In-Reply-To: <492327@nixpkgs.nixlore.dev>
References: <492327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492327#issuecomment-3979752138
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to get rid of the merge commits that trip ci, I advise you to
```
git reset --keep 16f259d4b2e3011a4aa739af13bdbdb372afaf41
git fetch origin
git rebase origin/nixos-unstable
```
