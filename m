From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaziPlugins.recycle-bin: init at 1.0.0
Date: Thu, 28 Aug 2025 00:37:24 +0000
Message-ID: <435142.c3230486364@nixpkgs.nixlore.dev>
In-Reply-To: <435142@nixpkgs.nixlore.dev>
References: <435142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435142#issuecomment-3230486364
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```shell
> > git add pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
> > ```
> 
> @khaneliman I cloned my fork with `gh repo clone guttermonk/nixpkgs` but when I ran `git reset HEAD~3` it deleted a bunch of the files (including all the yazi plugins). This causes the `git add pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix` to give these errors:
> 
> ```
> warning: could not open directory 'pkgs/by-name/ya/yazi/plugins/recycle-bin/': No such file or directory
> fatal: pathspec 'pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix' did not match any files
> ```

Not sure why you need to `gh repo clone`. Should just be the latest commits on the branch you were working on and created a PR from. But, I see you created the PR from `master` so you didn't create a feature branch to PR from. Not sure if that has anything to do with it, I tested the commands I used from a normal git clone of the repo before I posted them. 

> I'm curious, could the order of the commits result in a merge conflict here, or are there other concerns?

Just following our contributing guidelines for proper commit conventions and commits that aren't known broken / fixups. There are 2 commits that say `init`, both have an incorrect version. First one has incorrect hashes, so that's introducing a commit with a build error. One is not the init of the module, but is fixing a commit and introducing a maintainer to the module.
