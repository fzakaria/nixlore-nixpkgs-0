From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plumbum: fix build on Darwin
Date: Sun, 16 Aug 2026 08:55:07 +0000
Message-ID: <551884.c5306629041@nixpkgs.nixlore.dev>
In-Reply-To: <551884@nixpkgs.nixlore.dev>
References: <551884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551884#issuecomment-5306629041
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 551884`
Commit: [`0cf77544b9394ed19f04f8675a6f804ec84dc676`](https://github.com/NixOS/nixpkgs/commit/0cf77544b9394ed19f04f8675a6f804ec84dc676) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0cf77544b9394ed19f04f8675a6f804ec84dc676..pull/551884/head))
Merge: [`1832aad6469a7ae4f3de24d206e9c28dca6715e7`](https://github.com/NixOS/nixpkgs/commit/1832aad6469a7ae4f3de24d206e9c28dca6715e7)

Triggered by @mnixry (32300164)
Logs: https://github.com/mnixry/nixpkgs-review-gha/actions/runs/31934575550/attempts/1

---
### `x86_64-linux`
:x: 9 packages failed to build:

- angr-management
- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python313Packages.habitipy
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop
- python314Packages.habitipy
:white_check_mark: 17 packages built:

- adenum
- copier
- flexget
- pwntools
- python313Packages.copier
- python313Packages.copier-template-tester
- python313Packages.plumbum
- python313Packages.pwntools
- python313Packages.rpyc
- python313Packages.streamcontroller-plugin-tools
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.plumbum
- python314Packages.pwntools
- python314Packages.rpyc
- python314Packages.streamcontroller-plugin-tools
- streamcontroller

---
### `aarch64-linux`
:x: 9 packages failed to build:

- angr-management
- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python313Packages.habitipy
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop
- python314Packages.habitipy
:white_check_mark: 17 packages built:

- adenum
- copier
- flexget
- pwntools
- python313Packages.copier
- python313Packages.copier-template-tester
- python313Packages.plumbum
- python313Packages.pwntools
- python313Packages.rpyc
- python313Packages.streamcontroller-plugin-tools
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.plumbum
- python314Packages.pwntools
- python314Packages.rpyc
- python314Packages.streamcontroller-plugin-tools
- streamcontroller

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 9 packages failed to build:

- flexget
- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python313Packages.habitipy
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop
- python314Packages.habitipy
:white_check_mark: 13 packages built:

- adenum
- copier
- pwntools
- python313Packages.copier
- python313Packages.copier-template-tester
- python313Packages.plumbum
- python313Packages.pwntools
- python313Packages.rpyc
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.plumbum
- python314Packages.pwntools
- python314Packages.rpyc
