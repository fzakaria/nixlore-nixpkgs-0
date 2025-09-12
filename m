From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pypy: fix installPhase
Date: Fri, 12 Sep 2025 08:19:42 +0000
Message-ID: <442224.c3284256852@nixpkgs.nixlore.dev>
In-Reply-To: <442224@nixpkgs.nixlore.dev>
References: <442224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442224#issuecomment-3284256852
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442224`
Commit: [`57cfcfa34d2a9c7050346268a13c03879c6edbd6`](https://github.com/NixOS/nixpkgs/commit/57cfcfa34d2a9c7050346268a13c03879c6edbd6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57cfcfa34d2a9c7050346268a13c03879c6edbd6..pull/442224/head))
Merge: [`6a2e73b51c8c5212a51ccbeea4a43669d3c25179`](https://github.com/NixOS/nixpkgs/commit/6a2e73b51c8c5212a51ccbeea4a43669d3c25179)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/17663461505

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- cvs2svn
- cvs2svn.dist
- fbpanel
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310
- tests.writers.simple.pypy3NoLibs

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 6 packages built:

- cvs2svn
- cvs2svn.dist
- fbpanel
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- cvs2svn
- cvs2svn.dist
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310
- tests.writers.simple.pypy3NoLibs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- cvs2svn
- cvs2svn.dist
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310
- tests.writers.simple.pypy3NoLibs
