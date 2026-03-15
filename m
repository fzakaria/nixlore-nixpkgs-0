From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plzip: 1.12 -> 1.13
Date: Sun, 15 Mar 2026 07:00:11 +0000
Message-ID: <499819.c4062423180@nixpkgs.nixlore.dev>
In-Reply-To: <499819@nixpkgs.nixlore.dev>
References: <499819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499819#issuecomment-4062423180
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499819`
Commit: `b913dee4f0de62ea818a5b5610d06d7b268e1312`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- plzip
- plzip.info
- plzip.man

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `aarch64-darwin`

plzip
<pre> 363  (stdin): Not enough memory.
 364cmp: EOF on &#x27;out2&#x27; which is empty
 365 390(LZIp) 398(LZIp)
warning: header HD=3 detection requires lzlib 1.10 or newer  (stdin): Not enough memory.
 416(LZIp) 424(LZIp) 390(LZiP) 398(LZiP)  (stdin): Not enough memory.
 416(LZiP) 424(LZiP) 390(LZip) 398(LZip)  (stdin): Not enough memory.
 416(LZip) 424(LZip) 390(LzIP) 398(LzIP)  (stdin): Not enough memory.
 416(LzIP) 424(LzIP) 390(LzIp) 398(LzIp)  (stdin): Not enough memory.
 416(LzIp) 424(LzIp) 390(LziP) 398(LziP)  (stdin): Not enough memory.
 416(LziP) 424(LziP) 390(lZIP) 398(lZIP)  (stdin): Not enough memory.
 416(lZIP) 424(lZIP) 390(lZIp) 398(lZIp)  (stdin): Not enough memory.
 416(lZIp) 424(lZIp) 390(lZiP) 398(lZiP)  (stdin): Not enough memory.
 416(lZiP) 424(lZiP) 390(lzIP) 398(lzIP)  (stdin): Not enough memory.
 416(lzIP) 424(lzIP)
warning: header truncation detection requires lzlib 1.8 or newer 469 473  (stdin): Not enough memory.
 476  (stdin): Not enough memory.
 482cmp: EOF on &#x27;out&#x27; which is empty
 483
tests failed.
make: *** [Makefile:90: check] Error 1</pre>
