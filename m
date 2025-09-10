From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Wed, 10 Sep 2025 12:03:10 +0000
Message-ID: <440684.c3274644831@nixpkgs.nixlore.dev>
In-Reply-To: <440684@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#issuecomment-3274644831
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440684`
Commit: [`c67c893c70e3169bec25c01e61b3f9ee559c57e9`](https://github.com/NixOS/nixpkgs/commit/c67c893c70e3169bec25c01e61b3f9ee559c57e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c67c893c70e3169bec25c01e61b3f9ee559c57e9..pull/440684/head))
Merge: [`62f0d6e3550b93ad20f6b9c666d871ccf1e22eda`](https://github.com/NixOS/nixpkgs/commit/62f0d6e3550b93ad20f6b9c666d871ccf1e22eda)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/17612776522

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ostui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ostui

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ostui

---

Error logs: `x86_64-darwin`

ostui
<pre>rdx    0x434c4e47432b2b00
rdi    0x1
rsi    0x1
rbp    0x31055c4e0
rsp    0x31055b8d8
r8     0x31055be18
r9     0xffffff80
r10    0x7ff802934694
r11    0xf20
r12    0x31055c478
r13    0x7ff8026b80c0
r14    0x31055be18
r15    0x3
rip    0x20019008070c10
rflags 0x202
cs     0x2b
fs     0x0
gs     0x0
FAIL	ser1.net/ostui	29.148s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ostui

---

Error logs: `aarch64-darwin`

ostui
<pre>r16     0x148
r17     0x20c165fa8
r18     0x0
r19     0x6
r20     0x103
r21     0x20b115fe0
r22     0x208af8000
r23     0x1367051c0
r24     0x0
r25     0x208e7cd38
r26     0xc00000020c90e558
r27     0x208e7cd38
r28     0x16d7fc020
r29     0x16d7fab60
lr      0x19d00688c
sp      0x16d7fab40
pc      0x19cfcd388
fault   0x19cfcd388
FAIL	ser1.net/ostui	0.367s
FAIL</pre>
