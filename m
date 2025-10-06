From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coiled: 1.121.0 -> 1.124.0
Date: Mon, 06 Oct 2025 17:18:05 +0000
Message-ID: <448770.c3372934811@nixpkgs.nixlore.dev>
In-Reply-To: <448770@nixpkgs.nixlore.dev>
References: <448770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448770#issuecomment-3372934811
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package seems to fail to build [x86_64-linux, aarch64-linux](https://github.com/NixOS/nixpkgs/pull/448770#issuecomment-3371254765) on CI, but builds fine for `x86_64-linux` locally.

```
Successfully managed to find version 1.124.0 in the output of the command /nix/store/156gimlixaw44kgvh1inr6bphmc217ay-python3.13-coiled-1.124.0/bin/coiled --version
1.124.0
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: coiled
/nix/store/156gimlixaw44kgvh1inr6bphmc217ay-python3.13-coiled-1.124.0
```
