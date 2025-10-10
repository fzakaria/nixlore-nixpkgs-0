From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysklogd: 1.5.1 -> 2.7.2, replace with maintained fork
Date: Fri, 10 Oct 2025 18:47:30 +0000
Message-ID: <450725.c3391816255@nixpkgs.nixlore.dev>
In-Reply-To: <450725@nixpkgs.nixlore.dev>
References: <450725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450725#issuecomment-3391816255
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450725`
Commit: [`896b802228dc4157c2d37e0fb4997787a25f5bf8`](https://github.com/NixOS/nixpkgs/commit/896b802228dc4157c2d37e0fb4997787a25f5bf8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/896b802228dc4157c2d37e0fb4997787a25f5bf8..pull/450725/head))
Merge: [`2b3887057ca57017a581ce92e93bea59e38ca37d`](https://github.com/NixOS/nixpkgs/commit/2b3887057ca57017a581ce92e93bea59e38ca37d)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/18415253589

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450725-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/m8dy7ki7sh0r32r92bcss04vf40lffrb-sysklogd-2.7.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450725-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/xsayahij36w825lqqn7rz8z9y8awsmys-sysklogd-2.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sysklogd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sysklogd

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sysklogd

---

Error logs: `x86_64-darwin`

sysklogd
<pre>make[2]: Leaving directory &#x27;/nix/build/nix-8888-1324690660/source/man&#x27;
Making all in src
make[2]: Entering directory &#x27;/nix/build/nix-8888-1324690660/source/src&#x27;
  CC       logger-logger.o
In file included from logger.c:48:
./compat.h:129:2: error: call to undeclared function &#x27;strlcpy&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  129 |         strlcpy(buf, optarg, sizeof(buf));
      |         ^
logger.c:202:2: error: call to undeclared function &#x27;strlcpy&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  202 |         strlcpy(buf, arg, sizeof(buf));
      |         ^
logger.c:367:5: error: call to undeclared function &#x27;strlcpy&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  367 |                                 strlcpy(log.log_hostname, optarg, sizeof(log.log_hostname));
      |                                 ^
3 errors generated.
make[2]: *** [Makefile:654: logger-logger.o] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-8888-1324690660/source/src&#x27;
make[1]: *** [Makefile:519: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-8888-1324690660/source&#x27;
make: *** [Makefile:407: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sysklogd

---

Error logs: `aarch64-darwin`

sysklogd
<pre>make[2]: Leaving directory &#x27;/nix/build/nix-6167-2648902818/source/man&#x27;
Making all in src
make[2]: Entering directory &#x27;/nix/build/nix-6167-2648902818/source/src&#x27;
  CC       logger-logger.o
In file included from logger.c:48:
./compat.h:129:2: error: call to undeclared function &#x27;strlcpy&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  129 |         strlcpy(buf, optarg, sizeof(buf));
      |         ^
logger.c:202:2: error: call to undeclared function &#x27;strlcpy&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  202 |         strlcpy(buf, arg, sizeof(buf));
      |         ^
logger.c:367:5: error: call to undeclared function &#x27;strlcpy&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  367 |                                 strlcpy(log.log_hostname, optarg, sizeof(log.log_hostname));
      |                                 ^
3 errors generated.
make[2]: *** [Makefile:654: logger-logger.o] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-6167-2648902818/source/src&#x27;
make[1]: *** [Makefile:519: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-6167-2648902818/source&#x27;
make: *** [Makefile:407: all] Error 2</pre>
