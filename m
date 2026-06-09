From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next-26.05] rsync: 3.4.3 -> 3.4.4
Date: Tue, 09 Jun 2026 18:27:08 +0000
Message-ID: <529584.c4662775899@nixpkgs.nixlore.dev>
In-Reply-To: <529584@nixpkgs.nixlore.dev>
References: <529584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529584#issuecomment-4662775899
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it's still busted on darwin:

https://hydra.nixos.org/build/331421136/nixlog/1

```
SKIP    chmod-option (Can't chmod)
----- chmod-symlink-race log follows
Testing for symlinks using 'test -h'
FAIL [A: legit dir-symlink within tree]: rc=-1 errno=20 (Not a directory), expected success
```
