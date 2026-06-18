From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: disable flaky AsyncFileWriter.discard test
Date: Thu, 18 Jun 2026 11:31:28 +0000
Message-ID: <512802.c4741500638@nixpkgs.nixlore.dev>
In-Reply-To: <512802@nixpkgs.nixlore.dev>
References: <512802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512802#issuecomment-4741500638
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`844ab1c`](https://github.com/Defelo/nixpkgs-review-gha/commit/844ab1c54c7b3c8d96fcf2c4c82185e2f2634d98))

Command: `nixpkgs-review pr 512802`
Commit: [`47856f732338aef177fe58b9487ed7d4c54ce2e7`](https://github.com/NixOS/nixpkgs/commit/47856f732338aef177fe58b9487ed7d4c54ce2e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47856f732338aef177fe58b9487ed7d4c54ce2e7..pull/512802/head))
Merge: [`0ae73c1cb50ce79700dba38e88021e19d25bcb45`](https://github.com/NixOS/nixpkgs/commit/0ae73c1cb50ce79700dba38e88021e19d25bcb45)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/27751510579/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- edencommon
- fb303
- fbthrift
- fizz
- folly
- mvfst
- python313Packages.pywatchman
- python314Packages.pywatchman
- rs-git-fsmonitor
- wangle
- watchman
- wdt

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- edencommon
- fb303
- fbthrift
- python313Packages.pywatchman
- python314Packages.pywatchman
- rs-git-fsmonitor
- wangle
- watchman

  :white_check_mark: 3 packages built:

- fizz
- folly
- mvfst

---
### `x86_64-darwin` (sandbox = false)

  :x: 11 packages failed to build:

- edencommon
- fb303
- fbthrift
- fizz
- folly
- mvfst
- python313Packages.pywatchman
- python314Packages.pywatchman
- rs-git-fsmonitor
- wangle
- watchman

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 11 packages built:

- edencommon
- fb303
- fbthrift
- fizz
- folly
- mvfst
- python313Packages.pywatchman
- python314Packages.pywatchman
- rs-git-fsmonitor
- wangle
- watchman
