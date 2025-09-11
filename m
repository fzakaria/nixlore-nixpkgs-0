From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitro: init at 0.3
Date: Thu, 11 Sep 2025 03:55:23 +0000
Message-ID: <441378.c3277312697@nixpkgs.nixlore.dev>
In-Reply-To: <441378@nixpkgs.nixlore.dev>
References: <441378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441378#issuecomment-3277312697
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441378`
Commit: [`a3d167fe188c548fc30b16bb2b7d3e182b195793`](https://github.com/NixOS/nixpkgs/commit/a3d167fe188c548fc30b16bb2b7d3e182b195793) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3d167fe188c548fc30b16bb2b7d3e182b195793..pull/441378/head))
Merge: [`4410c763040ccead1f9d895cbe621c48c2a3601b`](https://github.com/NixOS/nixpkgs/commit/4410c763040ccead1f9d895cbe621c48c2a3601b)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/17633427612

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nitro
- nitro.man

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- nitro
- nitro.man

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- nitro
- nitro.man

---

Error logs: `x86_64-darwin`

nitro
<pre>/nix/store/p7rrw0n9rx3pd5klpvigxb32daa4c4zj-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/unistd.h:470:6: note: &#x27;pipe&#x27; declared here
  470 | int      pipe(int [2]);
      |          ^
nitro.c:1037:8: error: call to undeclared function &#x27;pipe2&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 1037 |                         if (pipe2(services[j].log_in, O_CLOEXEC) &lt; 0) {
      |                             ^
nitro.c:1214:48: error: use of undeclared identifier &#x27;SOCK_CLOEXEC&#x27;
 1214 |         int checksock = socket(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0);
      |                                                       ^
nitro.c:1227:45: error: use of undeclared identifier &#x27;SOCK_CLOEXEC&#x27;
 1227 |         controlsock = socket(AF_UNIX, SOCK_DGRAM | SOCK_CLOEXEC, 0);
      |                                                    ^
nitro.c:1620:3: error: call to undeclared function &#x27;dup3&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 1620 |                 dup3(nullfd, 3, O_CLOEXEC);
      |                 ^
nitro.c:1666:6: error: call to undeclared function &#x27;pipe2&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 1666 |         if (pipe2(selfpipe, O_NONBLOCK | O_CLOEXEC) &lt; 0)
      |             ^
6 errors generated.
make: *** [&lt;builtin&gt;: nitro] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- nitro
- nitro.man

---

Error logs: `aarch64-darwin`

nitro
<pre>/nix/store/rhlyld20zdzdi5wghb4b12gw52s9whr9-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/unistd.h:470:6: note: &#x27;pipe&#x27; declared here
  470 | int      pipe(int [2]);
      |          ^
nitro.c:1037:8: error: call to undeclared function &#x27;pipe2&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 1037 |                         if (pipe2(services[j].log_in, O_CLOEXEC) &lt; 0) {
      |                             ^
nitro.c:1214:48: error: use of undeclared identifier &#x27;SOCK_CLOEXEC&#x27;
 1214 |         int checksock = socket(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0);
      |                                                       ^
nitro.c:1227:45: error: use of undeclared identifier &#x27;SOCK_CLOEXEC&#x27;
 1227 |         controlsock = socket(AF_UNIX, SOCK_DGRAM | SOCK_CLOEXEC, 0);
      |                                                    ^
nitro.c:1620:3: error: call to undeclared function &#x27;dup3&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 1620 |                 dup3(nullfd, 3, O_CLOEXEC);
      |                 ^
nitro.c:1666:6: error: call to undeclared function &#x27;pipe2&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 1666 |         if (pipe2(selfpipe, O_NONBLOCK | O_CLOEXEC) &lt; 0)
      |             ^
6 errors generated.
make: *** [&lt;builtin&gt;: nitro] Error 1</pre>
