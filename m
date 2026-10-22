From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.99.0 -> 1.99.1
Date: Thu, 22 Oct 2026 21:10:34 +0000
Message-ID: <574572.c6351390086@nixpkgs.nixlore.dev>
In-Reply-To: <574572@nixpkgs.nixlore.dev>
References: <574572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574572#issuecomment-6351390086
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break on armv6:
```
error: <inline asm>:15:1: invalid instruction, any one of the following would fix this:
bx lr
^

error: could not compile `compiler_builtins` (lib)
```
