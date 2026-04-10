From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] signal-desktop: 8.4.1 -> 8.6.0
Date: Fri, 10 Apr 2026 09:51:39 +0000
Message-ID: <508565.r4088799132@nixpkgs.nixlore.dev>
In-Reply-To: <508565@nixpkgs.nixlore.dev>
References: <508565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508565#pullrequestreview-4088799132
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tests are a bit flaky in `nixpkgs-review-gha`. Tested basic functionality, LGTM.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508565 -a nixosTests.signal-desktop`
Commit: [`63e95132ae2aace85e780cc7c767cd42f1b95979`](https://github.com/NixOS/nixpkgs/commit/63e95132ae2aace85e780cc7c767cd42f1b95979) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63e95132ae2aace85e780cc7c767cd42f1b95979..pull/508565/head))
Merge: [`b241ac8d19ccc50eedca304dc8f2ba06ed6fcbb8`](https://github.com/NixOS/nixpkgs/commit/b241ac8d19ccc50eedca304dc8f2ba06ed6fcbb8)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/24235082953

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.signal-desktop

  :white_check_mark: 1 package built:

- signal-desktop

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.signal-desktop

  :white_check_mark: 1 package built:

- signal-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nixosTests.signal-desktop

  :white_check_mark: 1 package built:

- signal-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nixosTests.signal-desktop

  :white_check_mark: 1 package built:

- signal-desktop

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
