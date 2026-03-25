From: "esther-ff" <esther-ff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ezquake: fix build
Date: Wed, 25 Mar 2026 16:05:37 +0000
Message-ID: <503208.c4127827826@nixpkgs.nixlore.dev>
In-Reply-To: <503208@nixpkgs.nixlore.dev>
References: <503208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503208#issuecomment-4127827826
X-GitHub-Login: esther-ff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package itself builds without any issues and yields a valid executable.
```
λ nixpkgs (ezquake-fix) 🡺 file result/bin/ezquake
result/bin/ezquake: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, not stripped
```

the compiled program *seems* to work properly (doesn't have any missing dependencies, etc...).
