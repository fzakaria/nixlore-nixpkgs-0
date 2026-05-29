From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Fri, 29 May 2026 02:17:34 +0000
Message-ID: <523139.c4569904210@nixpkgs.nixlore.dev>
In-Reply-To: <523139@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#issuecomment-4569904210
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523139 --additional-package folly.passthru.tests`
Commit: `08423771b0ffd39d3776891f2a63a40d642aa426`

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
