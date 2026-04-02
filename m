From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boringssl: 0.20260211.0 -> 0.20260327.0
Date: Thu, 02 Apr 2026 11:31:37 +0000
Message-ID: <505848.r4050064207@nixpkgs.nixlore.dev>
In-Reply-To: <505848@nixpkgs.nixlore.dev>
References: <505848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505848#pullrequestreview-4050064207
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All packages seem to build fine. No new failures. Everything runs fine on `x86_64-linux` 👍

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505848`
Commit: [`f0407d94328eec9c131d2cecb7ec0e2a3ab05309`](https://github.com/NixOS/nixpkgs/commit/f0407d94328eec9c131d2cecb7ec0e2a3ab05309) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0407d94328eec9c131d2cecb7ec0e2a3ab05309..pull/505848/head))
Merge: [`7df12144e09d50073e09e76526fe39ce7d9f8ab0`](https://github.com/NixOS/nixpkgs/commit/7df12144e09d50073e09e76526fe39ce7d9f8ab0)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/23896179223

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- mautrix-signal

  :white_check_mark: 10 packages built:

- boringssl
- boringssl.bin
- boringssl.dev
- janus-gateway
- janus-gateway.dev
- janus-gateway.doc
- janus-gateway.man
- libsignal-ffi
- signal-desktop
- ustreamer

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- mautrix-signal

  :white_check_mark: 10 packages built:

- boringssl
- boringssl.bin
- boringssl.dev
- janus-gateway
- janus-gateway.dev
- janus-gateway.doc
- janus-gateway.man
- libsignal-ffi
- signal-desktop
- ustreamer

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- mautrix-signal

  :white_check_mark: 5 packages built:

- boringssl
- boringssl.bin
- boringssl.dev
- libsignal-ffi
- signal-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- mautrix-signal

  :white_check_mark: 5 packages built:

- boringssl
- boringssl.bin
- boringssl.dev
- libsignal-ffi
- signal-desktop

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
