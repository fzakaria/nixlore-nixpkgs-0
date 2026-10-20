From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] murex: 7.2.1001 -> 7.3.1231
Date: Tue, 20 Oct 2026 16:44:58 +0000
Message-ID: <572591.c6296138249@nixpkgs.nixlore.dev>
In-Reply-To: <572591@nixpkgs.nixlore.dev>
References: <572591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572591#issuecomment-6296138249
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572591`
Commit: [`e85b7352f439a4d97648b014df4dbb38461f9ff0`](https://github.com/NixOS/nixpkgs/commit/e85b7352f439a4d97648b014df4dbb38461f9ff0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e85b7352f439a4d97648b014df4dbb38461f9ff0..pull/572591/head))
Merge: [`e371dee4e2bbbeb748c9327187a19d3c828c4b5f`](https://github.com/NixOS/nixpkgs/commit/e371dee4e2bbbeb748c9327187a19d3c828c4b5f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39457386937/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/56xxfbkrb37kn0fgwsz3xgz68f64brwz-murex-7.3.1231
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fyyikpilzb20w831v3l7w1zrx28zh9yi-murex-7.3.1231
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2nfc038jcs9mbq0kzcgbjpzg59wd1sl6-murex-7.3.1231
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- murex

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- murex

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- murex
