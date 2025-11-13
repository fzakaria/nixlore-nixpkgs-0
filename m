From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.2.0 -> 4.2.1
Date: Thu, 13 Nov 2025 14:45:24 +0000
Message-ID: <461243.c3528159621@nixpkgs.nixlore.dev>
In-Reply-To: <461243@nixpkgs.nixlore.dev>
References: <461243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461243#issuecomment-3528159621
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python tests on darwin are failing. It looks like this is happening now on master too. I'd built the 4.2.0 PR version on aarch64-darwin so maybe it's triggered by another change, but we need to fix this.
```
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-7396-2102772239/source/tests/pexpects/disable_mouse.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-7396-2102772239/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-7396-2102772239/fishtest-root-0jwqqi_o/fishtest-kdpxxqqm
```
