From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: update version to latest release 1.75.1 -> 1.76.0
Date: Fri, 23 Jan 2026 15:33:18 +0000
Message-ID: <482387.r3698148853@nixpkgs.nixlore.dev>
In-Reply-To: <482387@nixpkgs.nixlore.dev>
References: <482387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482387#pullrequestreview-3698148853
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

You are updating `grpc_cli`, not the main pckage so it's probably the best to call the update commit `grpc_cli: 1.75.1 -> 1.76.0` (also make sure to update the PR title accordingly). Other than that, LGTM.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482387`
Commit: [`76937a68edf3c1a2432aa46719a7bfbaf86751e0`](https://github.com/NixOS/nixpkgs/commit/76937a68edf3c1a2432aa46719a7bfbaf86751e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76937a68edf3c1a2432aa46719a7bfbaf86751e0..pull/482387/head))
Merge: [`7607517aa75f0136cae7daad8d3a25d6bb7a4318`](https://github.com/NixOS/nixpkgs/commit/7607517aa75f0136cae7daad8d3a25d6bb7a4318)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/21290696159

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grpc_cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grpc_cli

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
