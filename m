From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf: 2.14.3 -> 3.1.0
Date: Sat, 03 Oct 2026 08:05:59 +0000
Message-ID: <568090.c5967020921@nixpkgs.nixlore.dev>
In-Reply-To: <568090@nixpkgs.nixlore.dev>
References: <568090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568090#issuecomment-5967020921
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568090 --extra-nixpkgs-config '{ allowUnfree = true; }'`
Commit: [`fe0bdfc76696f12b357d2dc391bcee5b21aed7e9`](https://github.com/NixOS/nixpkgs/commit/fe0bdfc76696f12b357d2dc391bcee5b21aed7e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe0bdfc76696f12b357d2dc391bcee5b21aed7e9..pull/568090/head))
Merge: [`be5b1134bd2493de77ae4c89da243c991d573e76`](https://github.com/NixOS/nixpkgs/commit/be5b1134bd2493de77ae4c89da243c991d573e76)

Triggered by @IanHollow (72767437)
Logs: https://github.com/IanHollow/nixpkgs-review-gha/actions/runs/37106155046/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- nixpkgs-manual
- stirling-pdf
- stirling-pdf-free
- stirling-pdf-desktop

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- stirling-pdf
- nixpkgs-manual
- stirling-pdf-free
- stirling-pdf-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- stirling-pdf
- stirling-pdf-desktop
- stirling-pdf-free
:white_check_mark: 1 package built:

- nixpkgs-manual
