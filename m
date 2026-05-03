From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa-unwrapped: 2.18.0 -> 2.18.2; nixos/tests/firefoxpwa: ensure Jellyfin readiness and increase disk size
Date: Sun, 03 May 2026 13:39:55 +0000
Message-ID: <510973.c4366302217@nixpkgs.nixlore.dev>
In-Reply-To: <510973@nixpkgs.nixlore.dev>
References: <510973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510973#issuecomment-4366302217
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(1 test failing due to github missing kvm on that platform)

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510973 -a nixosTests.firefoxpwa`
Commit: [`cec1a8e6bd864cc0084d425dacf19c260d0e8168`](https://github.com/NixOS/nixpkgs/commit/cec1a8e6bd864cc0084d425dacf19c260d0e8168) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cec1a8e6bd864cc0084d425dacf19c260d0e8168..pull/510973/head))
Merge: [`184b61b5381927d32731fe87e8925ea2e428e615`](https://github.com/NixOS/nixpkgs/commit/184b61b5381927d32731fe87e8925ea2e428e615)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/25280369170

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.firefoxpwa

  :white_check_mark: 1 package built:

- firefoxpwa-unwrapped

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.firefoxpwa

  :white_check_mark: 1 package built:

- firefoxpwa-unwrapped

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
