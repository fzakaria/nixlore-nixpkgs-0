From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {swt,tuxguitar}: several small fixes
Date: Mon, 17 Nov 2025 21:45:35 +0000
Message-ID: <462254.c3543968267@nixpkgs.nixlore.dev>
In-Reply-To: <462254@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254#issuecomment-3543968267
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462254`
Commit: `3f4d46231c75d69267cc18639a6ed425c0d7cb06`

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- biglybt
- swt

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- biglybt
- swt

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- biglybt
- swt

---

Error logs: `x86_64-darwin`

swt
<pre>copying path &#x27;/nix/store/nl2zxyfrdklkz816k1zh8lgn809rvyhi-strip-java-archives-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
Running phase: unpackPhase
unpacking source archive /nix/store/fwa99qv5q4kp7dwxqarcj9g8p4v9ny3v-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/8kf8f5bfyfb7j33pzl3whnxdmnqpvm1a-bash-5.3p3/bin/bash gtk3
make: *** No rule to make target &#x27;gtk3&#x27;.  Stop.</pre>

---

Error logs: `aarch64-darwin`

swt
<pre>copying path &#x27;/nix/store/avby6yg434vw9llhyqil5f2hrwypvm14-strip-java-archives-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
Running phase: unpackPhase
unpacking source archive /nix/store/fwa99qv5q4kp7dwxqarcj9g8p4v9ny3v-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/ny5ngjbcqpn01bj3j8fxq1nbqiyaw78q-bash-5.3p3/bin/bash gtk3
make: *** No rule to make target &#x27;gtk3&#x27;.  Stop.</pre>
