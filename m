From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-decouple: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Wed, 29 Jul 2026 11:23:49 +0000
Message-ID: <533001.c5117077074@nixpkgs.nixlore.dev>
In-Reply-To: <533001@nixpkgs.nixlore.dev>
References: <533001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533001#issuecomment-5117077074
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result for [#533001](https://github.com/NixOS/nixpkgs/pull/533001)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533001`
Commit: [`4b1f0db79e44e19ff762fd61495c6d50d7203359`](https://github.com/NixOS/nixpkgs/commit/4b1f0db79e44e19ff762fd61495c6d50d7203359) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b1f0db79e44e19ff762fd61495c6d50d7203359..pull/533001/head))
Merge: [`d0bd1ee96ac3b197d29ac5e8349de1d41e2baf54`](https://github.com/NixOS/nixpkgs/commit/d0bd1ee96ac3b197d29ac5e8349de1d41e2baf54)

Logs: https://github.com/Ambossmann/nixpkgs-review-gha/actions/runs/30446602143/attempts/1

---
### `x86_64-linux`

  :x: 4 packages still failing to build (also failed on master):

- python313Packages.nidaqmx
- python313Packages.python-benedict
- python314Packages.nidaqmx
- python314Packages.python-benedict

  :white_check_mark: 6 packages built:

- mov-cli
- python313Packages.homelink-integration-api
- python313Packages.python-decouple
- python314Packages.homelink-integration-api
- python314Packages.python-decouple
- tests.home-assistant-components.gentex_homelink

---
### `aarch64-linux`

  :x: 4 packages still failing to build (also failed on master):

- python313Packages.nidaqmx
- python313Packages.python-benedict
- python314Packages.nidaqmx
- python314Packages.python-benedict

  :white_check_mark: 6 packages built:

- mov-cli
- python313Packages.homelink-integration-api
- python313Packages.python-decouple
- python314Packages.homelink-integration-api
- python314Packages.python-decouple
- tests.home-assistant-components.gentex_homelink

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages still failing to build (also failed on master):

- python313Packages.nidaqmx
- python313Packages.python-benedict
- python314Packages.nidaqmx
- python314Packages.python-benedict

  :white_check_mark: 5 packages built:

- mov-cli
- python313Packages.homelink-integration-api
- python313Packages.python-decouple
- python314Packages.homelink-integration-api
- python314Packages.python-decouple
