From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {cp2k,umpire}: fix cuda builds
Date: Thu, 22 Oct 2026 12:56:46 +0000
Message-ID: <576324.c6341301949@nixpkgs.nixlore.dev>
In-Reply-To: <576324@nixpkgs.nixlore.dev>
References: <576324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576324#issuecomment-6341301949
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alright, now also Sirius fixed, CP2K should build fine now with CUDA in all dependencies 🤞 (I got a hash mismatch for nccl from cuda though, while building. Did you also get that?)

I do not get a hash mismatch (I guess my nix store is too long of  a memory), but the lib error seems to persist:

```
result/bin/cp2k.psmp: error while loading shared libraries: libcuda.so.1: cannot open shared object file: No such file or directory
```
