From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond-unstable: 2.27.2 -> 2.27.3
Date: Thu, 22 Oct 2026 18:06:47 +0000
Message-ID: <563095.c6347771090@nixpkgs.nixlore.dev>
In-Reply-To: <563095@nixpkgs.nixlore.dev>
References: <563095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563095#issuecomment-6347771090
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563095`
Commit: [`ca3e28b816470a25360bef7ebb608e795ddeb293`](https://github.com/NixOS/nixpkgs/commit/ca3e28b816470a25360bef7ebb608e795ddeb293) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca3e28b816470a25360bef7ebb608e795ddeb293..pull/563095/head))
Merge: [`94376c4eb72487f05894ebe2b08942b636e55d0c`](https://github.com/NixOS/nixpkgs/commit/94376c4eb72487f05894ebe2b08942b636e55d0c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39825699321/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0wysz6hdvq7ql25if0d18pmwm947hkc7-lilypond-2.27.3 \
  /nix/store/saads2swd524ii38ixxldf6j3kqkcjiv-lilypond-2.27.3 \
  /nix/store/7akp5m99rjd9hdckadqzfs97pgm2lcl4-lilypond-2.27.3-man \
  /nix/store/7akp5m99rjd9hdckadqzfs97pgm2lcl4-lilypond-2.27.3-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1m1sfn8knr07i1j44xj6m3nwqvy20w8w-lilypond-2.27.3-man \
  /nix/store/1m1sfn8knr07i1j44xj6m3nwqvy20w8w-lilypond-2.27.3-man \
  /nix/store/qbdyg80bkha7fmj3w94vvsmsx044n702-lilypond-2.27.3 \
  /nix/store/5fyr7kr9kb03fi5hddmiiw8y2shha4pf-lilypond-2.27.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/28p4xr9hj6v4frmcp7vawcidsp7fkn1f-lilypond-2.27.3-man \
  /nix/store/28p4xr9hj6v4frmcp7vawcidsp7fkn1f-lilypond-2.27.3-man \
  /nix/store/01qw4fpj9r0vs1s8d83rh7qki1zx008f-lilypond-2.27.3 \
  /nix/store/d2gslsdcnylxp6c3q7pla9x1xa3fndlx-lilypond-2.27.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- lilypond-unstable
- lilypond-unstable-with-fonts

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- lilypond-unstable
- lilypond-unstable-with-fonts

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- lilypond-unstable
- lilypond-unstable-with-fonts
