From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaziPlugins.recycle-bin: init at 1.0.0
Date: Tue, 26 Aug 2025 23:20:11 +0000
Message-ID: <435142.c3226040117@nixpkgs.nixlore.dev>
In-Reply-To: <435142@nixpkgs.nixlore.dev>
References: <435142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435142#issuecomment-3226040117
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> git add pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
> ```

@khaneliman I cloned my fork with `gh repo clone guttermonk/nixpkgs` but when I ran `git reset HEAD~3` it deleted a bunch of the files (including all the yazi plugins). This causes the `git add pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix` to give these errors:
```
warning: could not open directory 'pkgs/by-name/ya/yazi/plugins/recycle-bin/': No such file or directory
fatal: pathspec 'pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix' did not match any files
```
