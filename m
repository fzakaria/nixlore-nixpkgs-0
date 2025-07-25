From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garble: 0.14.1 -> 0.14.2
Date: Fri, 25 Jul 2025 14:33:09 +0000
Message-ID: <428307.c3118112812@nixpkgs.nixlore.dev>
In-Reply-To: <428307@nixpkgs.nixlore.dev>
References: <428307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428307#issuecomment-3118112812
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# [nixpkgs-reviewd](https://github.com/Bot-wxt1221/nixpkgs-reviewd) workflow finished

**Status and logs**: https://github.com/Bot-wxt1221/nixpkgs-reviewd/actions/runs/16522884348

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428307`
Commit: `ab471185ff1dbd10880640a2fca857e985d228a3`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- garble

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428307`
Commit: `ab471185ff1dbd10880640a2fca857e985d228a3`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- garble

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428307`
Commit: `ab471185ff1dbd10880640a2fca857e985d228a3`

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- garble

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428307`
Commit: `ab471185ff1dbd10880640a2fca857e985d228a3`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- garble

---

Error logs: `aarch64-linux`

garble
<pre>--- FAIL: TestScript (0.02s)
    --- FAIL: TestScript/atomic (23.70s)
        testscript.go:584: # amd64 can typically run 386 programs,
            # which is handy to actually make this test useful.
            # We assume that the same applies to arm64.
            # Note that darwin is an exception compared to linux and windows,
            # as darwin/386 and darwin/arm are not supported. (23.690s)
            > [amd64] [!darwin] env GOARCH=386
            > [arm64] [!darwin] env GOARCH=arm
            > exec garble build
            [stderr]
            # test/main
            list math: not a dependency
            exit status 1
            [exit status 1]
            FAIL: testdata/script/atomic.txtar:9: unexpected command failure

FAIL
FAIL	mvdan.cc/garble	143.533s
FAIL</pre>
