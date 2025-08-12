From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaperglot-cli: 0-unstable-2025-07-18 -> 0-unstable-2025-08-11
Date: Tue, 12 Aug 2025 13:41:49 +0000
Message-ID: <433001.r3110691625@nixpkgs.nixlore.dev>
In-Reply-To: <433001@nixpkgs.nixlore.dev>
References: <433001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433001#pullrequestreview-3110691625
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This revision is actually same as v1.1.0

https://github.com/googlefonts/shaperglot/compare/v1.1.0...b7ba56e583e89a1c169f4ef7c3419e4e76e00974

We can probably package stable versions now.

1. https://github.com/NixOS/nixpkgs/blob/6f2facfedf73cc46317586459e3b0e4d29e3468a/pkgs/by-name/sh/shaperglot-cli/package.nix#L45-L46
2. https://github.com/googlefonts/shaperglot/commit/69add91ca4c6306cae5497e93c8ad96d7c2f83be

Although this is a separate task, I'll merge this version update for now.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433001`
Commit: `b4bfd166e3c359aebb20a15f37156e2264b1e0f3`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shaperglot-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shaperglot-cli

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- shaperglot-cli

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- shaperglot-cli

Reviewed-by: kachick <kachick@users.noreply.github.com>
