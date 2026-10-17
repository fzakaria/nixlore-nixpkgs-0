From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsql-tools: 2.1.0 -> 3.7.4
Date: Sat, 17 Oct 2026 02:30:20 +0000
Message-ID: <575069.c6228527265@nixpkgs.nixlore.dev>
In-Reply-To: <575069@nixpkgs.nixlore.dev>
References: <575069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575069#issuecomment-6228527265
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
env -u _PYTHON_SYSCONFIGDATA_NAME -u _PYTHON_HOST_PLATFORM LD_DEBUG=libs ./results/pgsql-tools-x86_64-linux/bin/ossdbtoolsservice_main --help 2>&1 >/dev/null | grep -E 'calling init: .*lib(ssl|crypto)\.so'
   1794602:	calling init: /nix/store/lazac5vw20j0pyahzbaxz8z8hyf7m9zf-openssl-3.5.9/lib/libcrypto.so.3
   1794602:	calling init: /nix/store/lazac5vw20j0pyahzbaxz8z8hyf7m9zf-openssl-3.5.9/lib/libssl.so.3
```
