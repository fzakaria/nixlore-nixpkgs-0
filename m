From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pebble: backport mutex lock fix
Date: Sun, 16 Aug 2026 21:33:04 +0000
Message-ID: <552776.c5309780830@nixpkgs.nixlore.dev>
In-Reply-To: <552776@nixpkgs.nixlore.dev>
References: <552776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552776#issuecomment-5309780830
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python{13,14}Packages.aocd` is an existing failure.

## :x: `nixpkgs-review` result for [#552776](https://github.com/NixOS/nixpkgs/pull/552776)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 552776`
Commit: [`10ef06723d043f481a121ea357e6134c8bf17aab`](https://github.com/NixOS/nixpkgs/commit/10ef06723d043f481a121ea357e6134c8bf17aab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10ef06723d043f481a121ea357e6134c8bf17aab..pull/552776/head))
Merge: [`0f10d89e330ed33f5a825c7486a4089e0a052baf`](https://github.com/NixOS/nixpkgs/commit/0f10d89e330ed33f5a825c7486a4089e0a052baf)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/31969786123/attempts/1

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.aocd
- python314Packages.aocd

  :white_check_mark: 5 packages built:

- aocd
- cvise
- python313Packages.pebble
- python314Packages.pebble
- shrinkray

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.aocd
- python314Packages.aocd

  :white_check_mark: 5 packages built:

- aocd
- cvise
- python313Packages.pebble
- python314Packages.pebble
- shrinkray

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.aocd
- python314Packages.aocd

  :white_check_mark: 3 packages built:

- aocd
- python313Packages.pebble
- python314Packages.pebble
