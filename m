From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime_36: 36.0.11 -> 36.0.12
Date: Thu, 02 Jul 2026 15:08:42 +0000
Message-ID: <537669.r4618821024@nixpkgs.nixlore.dev>
In-Reply-To: <537669@nixpkgs.nixlore.dev>
References: <537669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537669#pullrequestreview-4618821024
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No idea why neovim isn't even attempting a build, wasmtime changes LGTM.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537669 --extra-nixpkgs-config '{ allowBroken = true; }' --additional-package neovim.override { wasmSupport = true; }`
Commit: `9a3c1f06223594adfa8239ba155cb2b038ef339c`

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- neovim.override { wasmSupport = true; }

  :white_check_mark: 1 package built:

- wasmtime_36

Reviewed-by: nekowinston <nekowinston@users.noreply.github.com>
