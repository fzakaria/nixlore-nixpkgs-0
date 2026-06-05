From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/fuse: disable by default
Date: Fri, 05 Jun 2026 20:56:10 +0000
Message-ID: <528369.c4635461622@nixpkgs.nixlore.dev>
In-Reply-To: <528369@nixpkgs.nixlore.dev>
References: <528369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528369#issuecomment-4635461622
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> borgbackup (https://borgbackup.readthedocs.io/en/stable/usage/mount.html) @dotlambda @Scrumplex

As `borg mount` is executed interactively I don't see much of an issue here.

Output from `borg mount` when `programs.fuse.enable = false;`:
```
On calling fusermount posix_spawn failed: No such file or directory
posix_spawn(p)() for fusermount3 failed: No such file or directoryRuntime Error: FUSE mount failed
```

I think as long as it's documented, this should be okay.
