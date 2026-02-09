From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crossmacro: init at 0.9.6
Date: Mon, 09 Feb 2026 02:56:19 +0000
Message-ID: <481216.c3869015254@nixpkgs.nixlore.dev>
In-Reply-To: <481216@nixpkgs.nixlore.dev>
References: <481216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481216#issuecomment-3869015254
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481216`
Commit: `d5b6a136a624`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- crossmacro
- crossmacro-daemon

---

**Changes in this update (0.9.0 → 0.9.6):**
- Updated to version 0.9.6
- Updated Avalonia 11.3.10 → 11.3.11
- Updated Microsoft.Extensions.DependencyInjection 10.0.1 → 10.0.2
- Added SkiaSharp.NativeAssets.Linux.NoDependencies
- Added systemd capabilities (CAP_DAC_READ_SEARCH) for OpenRazer/Solaar device support
- Migrated from deprecated `xorg.*` to new package names (`libx11`, `libice`, etc.)
