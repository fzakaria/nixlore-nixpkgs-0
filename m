From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix building with musl
Date: Thu, 09 Jul 2026 16:35:57 +0000
Message-ID: <540039.c4927400278@nixpkgs.nixlore.dev>
In-Reply-To: <540039@nixpkgs.nixlore.dev>
References: <540039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540039#issuecomment-4927400278
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540039`
Commit: [`1b64dfd94400022890529d9f1aa99bf8052bbd4b`](https://github.com/NixOS/nixpkgs/commit/1b64dfd94400022890529d9f1aa99bf8052bbd4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b64dfd94400022890529d9f1aa99bf8052bbd4b..pull/540039/head))
Merge: [`22b5871d29d5717d761d46d9719d883ab8e37fd7`](https://github.com/NixOS/nixpkgs/commit/22b5871d29d5717d761d46d9719d883ab8e37fd7)

Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/29031552348/attempts/1

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- edencommon
- fb303
- fbthrift
- fizz
- mvfst
- python313Packages.pywatchman
- python314Packages.pywatchman
- rs-git-fsmonitor
- wangle
- watchman

  :white_check_mark: 2 packages built:

- folly
- wdt

---
### `aarch64-linux`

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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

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
