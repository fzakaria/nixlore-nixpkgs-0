From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucon64: init at 2.2.2
Date: Fri, 01 Aug 2025 11:52:44 +0000
Message-ID: <430088.c3144311950@nixpkgs.nixlore.dev>
In-Reply-To: <430088@nixpkgs.nixlore.dev>
References: <430088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430088#issuecomment-3144311950
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430088`

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/16674235730

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ucon64

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ucon64

---

Error logs: `aarch64-linux`

ucon64
<pre>      |           ~~~~~~~~~~~~~~~^~~~
misc/parallel.c:449:46: warning: unused parameter 'byte' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  449 | outportb (unsigned short port, unsigned char byte)
      |                                ~~~~~~~~~~~~~~^~~~
misc/parallel.c: In function 'outportw':
misc/parallel.c:521:26: warning: unused parameter 'port' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  521 | outportw (unsigned short port, unsigned short word)
      |           ~~~~~~~~~~~~~~~^~~~
misc/parallel.c:521:47: warning: unused parameter 'word' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  521 | outportw (unsigned short port, unsigned short word)
      |                                ~~~~~~~~~~~~~~~^~~~
misc/parallel.c: In function 'inportb':
misc/parallel.c:381:1: warning: control reaches end of non-void function [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-return-type-Wreturn-type8;;]
  381 | }
      | ^
misc/parallel.c: In function 'inportw':
misc/parallel.c:445:1: warning: control reaches end of non-void function [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-return-type-Wreturn-type8;;]
  445 | }
      | ^
make: *** [Makefile:174: misc/parallel.o] Error 1</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ucon64

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ucon64
