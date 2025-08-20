From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2: 0.7.0 -> 0.7.1, modernize
Date: Wed, 20 Aug 2025 18:26:57 +0000
Message-ID: <435226.r3137775534@nixpkgs.nixlore.dev>
In-Reply-To: <435226@nixpkgs.nixlore.dev>
References: <435226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435226#pullrequestreview-3137775534
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM so far.

Do I understand it correctly that this pulls down a chrome binary at runtime? Not sure if it is even possible to prevent that, but ideally it would take a binary from nix instead of from somewhere. This going through playwright might make that impossible though.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435226`
Commit: `486732f3171cec342485c01e2edf49d983dac7a8`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- d2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- d2

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- d2

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- d2

Reviewed-by: dwt <dwt@users.noreply.github.com>
