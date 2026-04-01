From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.36.5 dependencies hash update
Date: Wed, 01 Apr 2026 17:59:59 +0000
Message-ID: <505745.c4171966640@nixpkgs.nixlore.dev>
In-Reply-To: <505745@nixpkgs.nixlore.dev>
References: <505745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505745#issuecomment-4171966640
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `aarch64-linux` hash likely needs updating too, but I dont have the hardware to test the build.

I tried to build on `aarch64-linux`, and it seems that the hash is the same, so you're good!

```
error: hash mismatch in fixed-output derivation '/nix/store/fv7a87ynqb8c9lqfy6g57ysk0pyvhsjd-envoy-1.36.5-deps.tar.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-59sY+bpGsKMDthcj+jw00WhN+vsP5MOTXy0m8HJxebM=
error: Cannot build '/nix/store/zkgjql09l046hjxpsw3c5zab6h1912jx-envoy-1.36.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/idxf8sm5qlh3kkk5q9by9k1snrxz5j4v-envoy-1.36.5
```
