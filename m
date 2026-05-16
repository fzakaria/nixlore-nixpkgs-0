From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cometx: Add missing runtime dependencies
Date: Sat, 16 May 2026 16:57:52 +0000
Message-ID: <520976.c4467529198@nixpkgs.nixlore.dev>
In-Reply-To: <520976@nixpkgs.nixlore.dev>
References: <520976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520976#issuecomment-4467529198
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-darwin` 3.14 failure is due to `sentry-sdk`.

## `nixpkgs-review` result for [#520976](https://github.com/NixOS/nixpkgs/pull/520976)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520976`
Commit: [`9318ed905d396d0112dbe56a7adb485d8c72d549`](https://github.com/NixOS/nixpkgs/commit/9318ed905d396d0112dbe56a7adb485d8c72d549) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9318ed905d396d0112dbe56a7adb485d8c72d549..pull/520976/head))
Merge: [`764fc86931e163dc08edb2bdd278f0c3d970f92d`](https://github.com/NixOS/nixpkgs/commit/764fc86931e163dc08edb2bdd278f0c3d970f92d)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/25967454404

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.cometx
- python313Packages.cometx.dist
- python314Packages.cometx
- python314Packages.cometx.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.cometx
- python313Packages.cometx.dist
- python314Packages.cometx
- python314Packages.cometx.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- python314Packages.cometx
- python314Packages.cometx.dist

  :white_check_mark: 2 packages built:

- python313Packages.cometx
- python313Packages.cometx.dist
