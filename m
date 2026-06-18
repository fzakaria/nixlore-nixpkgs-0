From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-decouple: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Thu, 18 Jun 2026 15:05:27 +0000
Message-ID: <533001.c4743316976@nixpkgs.nixlore.dev>
In-Reply-To: <533001@nixpkgs.nixlore.dev>
References: <533001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533001#issuecomment-4743316976
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`04076f7`](https://github.com/Defelo/nixpkgs-review-gha/commit/04076f7df04b66831d730e9cb4f24e1664b6cb76))

Command: `nixpkgs-review pr 533001`
Commit: [`cfe4755d0092ac685a82d20507abdee170274826`](https://github.com/NixOS/nixpkgs/commit/cfe4755d0092ac685a82d20507abdee170274826) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cfe4755d0092ac685a82d20507abdee170274826..pull/533001/head))
Merge: [`c5b184782e4f9c066e216e7ed47f246de522aadd`](https://github.com/NixOS/nixpkgs/commit/c5b184782e4f9c066e216e7ed47f246de522aadd)

Logs: https://github.com/Ambossmann/nixpkgs-review-gha/actions/runs/27768494164

---
### `x86_64-linux`

  :x: 2 packages still failing to build (also failed on master):

- python313Packages.nidaqmx
- python314Packages.nidaqmx

  :white_check_mark: 8 packages built:

- mov-cli
- python313Packages.homelink-integration-api
- python313Packages.python-benedict
- python313Packages.python-decouple
- python314Packages.homelink-integration-api
- python314Packages.python-benedict
- python314Packages.python-decouple
- tests.home-assistant-components.gentex_homelink

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.gentex_homelink

  :x: 3 packages still failing to build (also failed on master):

- mov-cli
- python313Packages.nidaqmx
- python314Packages.nidaqmx

  :white_check_mark: 6 packages built:

- python313Packages.homelink-integration-api
- python313Packages.python-benedict
- python313Packages.python-decouple
- python314Packages.homelink-integration-api
- python314Packages.python-benedict
- python314Packages.python-decouple

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages still failing to build (also failed on master):

- python313Packages.nidaqmx
- python314Packages.nidaqmx

  :white_check_mark: 7 packages built:

- mov-cli
- python313Packages.homelink-integration-api
- python313Packages.python-benedict
- python313Packages.python-decouple
- python314Packages.homelink-integration-api
- python314Packages.python-benedict
- python314Packages.python-decouple
