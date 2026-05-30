From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Sat, 30 May 2026 13:42:57 +0000
Message-ID: <525824.c4582992365@nixpkgs.nixlore.dev>
In-Reply-To: <525824@nixpkgs.nixlore.dev>
References: <525824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525824#issuecomment-4582992365
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525824 --additional-package folly.passthru.tests`
Commit: `4273e28f4fc3c97d66ddd849d0ac4207089dbd52`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- edencommon
- fb303
- fbthrift
- fizz
- folly
- folly.passthru.tests.django
- python313Packages.pywatchman (folly.passthru.tests.pywatchman)
- watchman (folly.passthru.tests.watchman)
- mvfst
- python314Packages.pywatchman
- rs-git-fsmonitor
- wangle
- wdt

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- edencommon
- fb303
- fbthrift
- fizz
- folly
- folly.passthru.tests.django
- python313Packages.pywatchman (folly.passthru.tests.pywatchman)
- watchman (folly.passthru.tests.watchman)
- mvfst
- python314Packages.pywatchman
- rs-git-fsmonitor
- wangle

---
### `aarch64-darwin`

  :white_check_mark: 12 packages built:

- edencommon
- fb303
- fbthrift
- fizz
- folly
- folly.passthru.tests.django
- python313Packages.pywatchman (folly.passthru.tests.pywatchman)
- watchman (folly.passthru.tests.watchman)
- mvfst
- python314Packages.pywatchman
- rs-git-fsmonitor
- wangle
