From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinact: 3.3.0 -> 3.3.2
Date: Sun, 03 Aug 2025 18:15:08 +0000
Message-ID: <430707.r3082311726@nixpkgs.nixlore.dev>
In-Reply-To: <430707@nixpkgs.nixlore.dev>
References: <430707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430707#pullrequestreview-3082311726
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Same updating at https://nixpkgs-update-logs.nix-community.org/pinact/2025-07-26.log failed due to the go 1.24.5 was missing in nixpkgs.
We can build this update since merging https://github.com/NixOS/nixpkgs/commit/885017bf9e63391f9ab9222061fe075a8eefcaad

ref: https://github.com/suzuki-shunsuke/pinact/commit/5b7a8a32519519dfe7fdd452bb4a3c72274a3831#diff-33ef32bf6c23acb95f5902d7097b7a1d5128ca061167ec0716715b0b9eeaa5f6R3

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430707`
Commit: `716cca4ed6280ffd88a47ab28e2974df734a0fe0`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pinact

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pinact

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- pinact

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- pinact

Reviewed-by: kachick <kachick@users.noreply.github.com>
