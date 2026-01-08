From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avanor: init at 0.5.8
Date: Thu, 08 Jan 2026 02:19:50 +0000
Message-ID: <477938.c3721610363@nixpkgs.nixlore.dev>
In-Reply-To: <477938@nixpkgs.nixlore.dev>
References: <477938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477938#issuecomment-3721610363
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477938`
Commit: [`b2daddd6996d105394cf87bf0a9317b5e9f7f350`](https://github.com/NixOS/nixpkgs/commit/b2daddd6996d105394cf87bf0a9317b5e9f7f350) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2daddd6996d105394cf87bf0a9317b5e9f7f350..pull/477938/head))
Merge: [`eecb75ff869fd583025dc6d37044f7ab10a0a93a`](https://github.com/NixOS/nixpkgs/commit/eecb75ff869fd583025dc6d37044f7ab10a0a93a)

Logs: https://github.com/Zaczero/nixpkgs-review-gha/actions/runs/20803069059

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- avanor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- avanor

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- avanor

---

Error logs: `x86_64-darwin`

avanor
<pre>./creature/creature.h:324:37: warning: conversion from string literal to &#x27;char *&#x27; is deprecated [-Wc++11-compat-deprecated-writable-strings]
  324 |         virtual char * StdAnswer() {return &quot;You receive no answer.&quot;;}
      |                                            ^
game/cave.cpp:45:3: warning: conversion from string literal to &#x27;char *&#x27; is deprecated [-Wc++11-compat-deprecated-writable-strings]
   45 |                 &quot;####+####&quot;
      |                 ^
game/cave.cpp:58:3: warning: conversion from string literal to &#x27;char *&#x27; is deprecated [-Wc++11-compat-deprecated-writable-strings]
   58 |                 &quot;####+####&quot;
      |                 ^
game/cave.cpp:71:3: warning: conversion from string literal to &#x27;char *&#x27; is deprecated [-Wc++11-compat-deprecated-writable-strings]
   71 |                 &quot;##############&quot;
      |                 ^
game/cave.cpp:86:3: warning: conversion from string literal to &#x27;char *&#x27; is deprecated [-Wc++11-compat-deprecated-writable-strings]
   86 |                 &quot;#################&quot;
      |                 ^
game/cave.cpp:195:10: error: taking the address of a temporary object of type &#x27;XRect&#x27; [-Waddress-of-temporary]
  195 |         r.Setup(&amp;XRect(x, y, x + l, y + h));
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~
8 warnings and 1 error generated.
make: *** [Makefile:114: obj/cave.o] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- avanor

---

Error logs: `aarch64-darwin`

avanor
<pre>./creature/creature.h:324:37: warning: conversion from string literal to &#x27;char *&#x27; is deprecated [-Wc++11-compat-deprecated-writable-strings]
  324 |         virtual char * StdAnswer() {return &quot;You receive no answer.&quot;;}
      |                                            ^
game/cave.cpp:45:3: warning: conversion from string literal to &#x27;char *&#x27; is deprecated [-Wc++11-compat-deprecated-writable-strings]
   45 |                 &quot;####+####&quot;
      |                 ^
game/cave.cpp:58:3: warning: conversion from string literal to &#x27;char *&#x27; is deprecated [-Wc++11-compat-deprecated-writable-strings]
   58 |                 &quot;####+####&quot;
      |                 ^
game/cave.cpp:71:3: warning: conversion from string literal to &#x27;char *&#x27; is deprecated [-Wc++11-compat-deprecated-writable-strings]
   71 |                 &quot;##############&quot;
      |                 ^
game/cave.cpp:86:3: warning: conversion from string literal to &#x27;char *&#x27; is deprecated [-Wc++11-compat-deprecated-writable-strings]
   86 |                 &quot;#################&quot;
      |                 ^
game/cave.cpp:195:10: error: taking the address of a temporary object of type &#x27;XRect&#x27; [-Waddress-of-temporary]
  195 |         r.Setup(&amp;XRect(x, y, x + l, y + h));
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~
8 warnings and 1 error generated.
make: *** [Makefile:114: obj/cave.o] Error 1</pre>
