From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Sun, 25 Oct 2026 11:50:02 +0000
Message-ID: <563157.c6397263102@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-6397263102
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/llvm/llvm-project/pull/201370 
rocm llvm 23 source for is 'too old' for lto again :|. Not an immediate problem as `withLto` is already false on master.

```shell
# withLto ? true,
nom-build . --no-out-link -A pkgs.pkgsRocm.rocmPackages_10.hipify
ld: error: Invalid summary version 14. Version should be in the range [1-13].
```
