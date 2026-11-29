From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easytier: make easytier-web optional and default withQuic to true
Date: Sun, 29 Nov 2026 15:03:20 +0000
Message-ID: <595038.c7257784071@nixpkgs.nixlore.dev>
In-Reply-To: <595038@nixpkgs.nixlore.dev>
References: <595038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595038#issuecomment-7257784071
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595038`
Commit: [`6ba01cd2037260d7d4ebbcb1e0cd38b89d1ecda9`](https://github.com/NixOS/nixpkgs/commit/6ba01cd2037260d7d4ebbcb1e0cd38b89d1ecda9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ba01cd2037260d7d4ebbcb1e0cd38b89d1ecda9..pull/595038/head))
Merge: [`f804d59d0928faa2d099014a0159d5d9c5f18dea`](https://github.com/NixOS/nixpkgs/commit/f804d59d0928faa2d099014a0159d5d9c5f18dea)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46273687614/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/np278n1g4z64wdf4hrwdga86b80b9imc-terracotta-0.4.2 \
  /nix/store/k6a5q4jf8wz019ha1qpxxv77d6flywx2-nixpkgs-manual-27.05 \
  /nix/store/znpl3g5ipzw8l811srz4j95mdgn5cas8-easytier-2.7.1 \
  /nix/store/q2hfm66lv7lc9rv08j58r92z3cmw5rbr-hmcl-3.17.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/1hhm8ssvv7fn8qrk4mvdwnxp2b2byss0-easytier-2.7.1 \
  /nix/store/b6x12x37siwkainyyr2rvi63r68xgacq-nixpkgs-manual-27.05 \
  /nix/store/m4lnfa7hbsgylrpk3lgfs7zkvj1ys349-hmcl-3.17.2 \
  /nix/store/i5cgrv16d5yidpyg097z19chyxxwanfq-terracotta-0.4.2
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- easytier
- terracotta
- nixpkgs-manual
- hmcl

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- easytier
- hmcl
- nixpkgs-manual
- terracotta
