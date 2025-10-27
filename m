From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Packaged SGLauncher and SGNotes from SGDE project(second try reforking the repo)
Date: Mon, 27 Oct 2025 11:42:21 +0000
Message-ID: <456028.c3450857716@nixpkgs.nixlore.dev>
In-Reply-To: <456028@nixpkgs.nixlore.dev>
References: <456028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456028#issuecomment-3450857716
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. OP, note that we have local title conventions (apply for both commits and PRs). The correct format should be `PROGRAM: CHANGES`, if you're editing a package, or `nixos/PROGRAM: CHANGES`, if it's a NixOS module. See more in the contributing docs.
2. (not blocking, only for your own convenience) When submitting patches via PRs, never use the upstream's existing branches, branch out instead. Upstream branches are only needed to sync your fork with them with `git pull`, and rebasing `init/sg` onto fresher `master` is more convenient than `master` onto fresher `origin/master`

May `git commit --amend`, `git rebase -i` and `git push --force-with-lease` be with you 🖖
