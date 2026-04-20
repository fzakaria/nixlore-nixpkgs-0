From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus: Include TestFsType patch
Date: Mon, 20 Apr 2026 19:38:15 +0000
Message-ID: <511840.r4142923907@nixpkgs.nixlore.dev>
In-Reply-To: <511840@nixpkgs.nixlore.dev>
References: <511840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511840#pullrequestreview-4142923907
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A comment / context in the commit message why this was needed might be good. Other than that LGTM.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511840`
Commit: [`63e7ec69b65c8c770b5975044c7eede03fac686a`](https://github.com/NixOS/nixpkgs/commit/63e7ec69b65c8c770b5975044c7eede03fac686a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63e7ec69b65c8c770b5975044c7eede03fac686a..pull/511840/head))
Merge: [`6ade63fac15d429d116bfa9719ec84dd0d3e5167`](https://github.com/NixOS/nixpkgs/commit/6ade63fac15d429d116bfa9719ec84dd0d3e5167)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/24685421706

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- prometheus
- prometheus.cli
- prometheus.doc

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- prometheus
- prometheus.cli
- prometheus.doc

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- prometheus
- prometheus.cli
- prometheus.doc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- prometheus
- prometheus.cli
- prometheus.doc

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
