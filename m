From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.filebytes: fix build with python 3.14; several improvements
Date: Tue, 24 Mar 2026 14:00:41 +0000
Message-ID: <502166.c4118550294@nixpkgs.nixlore.dev>
In-Reply-To: <502166@nixpkgs.nixlore.dev>
References: <502166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502166#issuecomment-4118550294
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gef is an existing failure: https://hydra.nixos.org/job/nixpkgs/unstable/gef.x86_64-darwin

## `nixpkgs-review` result for [#502166](https://github.com/NixOS/nixpkgs/pull/502166)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502166`
Commit: [`f52df0ff93097dd82fc91e6919c58ab82ed47b4d`](https://github.com/NixOS/nixpkgs/commit/f52df0ff93097dd82fc91e6919c58ab82ed47b4d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f52df0ff93097dd82fc91e6919c58ab82ed47b4d..pull/502166/head))
Merge: [`2a390df5cb2add5ffedb28a1fccc9852fd65407a`](https://github.com/NixOS/nixpkgs/commit/2a390df5cb2add5ffedb28a1fccc9852fd65407a)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/23486998287

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- gef
- python313Packages.filebytes
- python313Packages.filebytes.dist
- python313Packages.ropper
- python313Packages.ropper.dist
- python314Packages.filebytes
- python314Packages.filebytes.dist
- python314Packages.ropper
- python314Packages.ropper.dist

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- gef
- python313Packages.filebytes
- python313Packages.filebytes.dist
- python313Packages.ropper
- python313Packages.ropper.dist
- python314Packages.filebytes
- python314Packages.filebytes.dist
- python314Packages.ropper
- python314Packages.ropper.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gef

  :white_check_mark: 8 packages built:

- python313Packages.filebytes
- python313Packages.filebytes.dist
- python313Packages.ropper
- python313Packages.ropper.dist
- python314Packages.filebytes
- python314Packages.filebytes.dist
- python314Packages.ropper
- python314Packages.ropper.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 9 packages built:

- gef
- python313Packages.filebytes
- python313Packages.filebytes.dist
- python313Packages.ropper
- python313Packages.ropper.dist
- python314Packages.filebytes
- python314Packages.filebytes.dist
- python314Packages.ropper
- python314Packages.ropper.dist
