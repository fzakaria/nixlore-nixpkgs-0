From: "develop7" <develop7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: 1.5.0 -> 2.0.2
Date: Thu, 26 Nov 2026 14:35:23 +0000
Message-ID: <592508.c7195037573@nixpkgs.nixlore.dev>
In-Reply-To: <592508@nixpkgs.nixlore.dev>
References: <592508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592508#issuecomment-7195037573
X-GitHub-Login: develop7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the 2.0 introduces an optional JIT which requires libllvm available to the binary. doesn't result in a crash, only a warning: 

```console
$  ucm --jit on
  JIT compilation needs LLVM version >= 20, searched these locations:
    libLLVM.so: not found on the dynamic loader's search path
    /usr/lib64/libLLVM.so.23.1: libedit.so.0: cannot open shared object file: No such file or directory
    /usr/lib64/libLLVMTableGen.so.23.1: libLLVM.so.23.1: cannot open shared object file: No such file or directory
```
