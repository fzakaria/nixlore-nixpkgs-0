From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.tiered-debug: fix tests with pluggy 1.7, python3Packages.es-client_8: init at 8.19.5, python3Packages.elastic-transport_9: init at 9.2.1, python3Packages.elasticsearch9: init at 9.3.0
Date: Tue, 10 Nov 2026 14:30:45 +0000
Message-ID: <586139.c6769999318@nixpkgs.nixlore.dev>
In-Reply-To: <586139@nixpkgs.nixlore.dev>
References: <586139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586139#issuecomment-6769999318
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586139`
Commit: [`15e6348698e4e141e6c918775b0a406449ef9b90`](https://github.com/NixOS/nixpkgs/commit/15e6348698e4e141e6c918775b0a406449ef9b90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15e6348698e4e141e6c918775b0a406449ef9b90..pull/586139/head))
Merge: [`49ad2c0162e43c8d6ab41b2d920aa0b50f5c3213`](https://github.com/NixOS/nixpkgs/commit/49ad2c0162e43c8d6ab41b2d920aa0b50f5c3213)

Triggered by @savyajha (3996019)
Logs: https://github.com/savyajha/nixpkgs-review-gha/actions/runs/42833578492/attempts/1

---
### `x86_64-linux`
:x: 3 packages failed to build:

- python314Packages.es-client
- elasticsearch-curator
- python313Packages.es-client
:white_check_mark: 2 packages built:

- python313Packages.tiered-debug
- python314Packages.tiered-debug

---
### `aarch64-linux`
:x: 3 packages failed to build:

- python314Packages.es-client
- elasticsearch-curator
- python313Packages.es-client
:white_check_mark: 2 packages built:

- python313Packages.tiered-debug
- python314Packages.tiered-debug

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- elasticsearch-curator
- python313Packages.es-client
- python314Packages.es-client
:white_check_mark: 2 packages built:

- python313Packages.tiered-debug
- python314Packages.tiered-debug
