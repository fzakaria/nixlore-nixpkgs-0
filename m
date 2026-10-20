From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyjnius: 1.7.0 -> 1.9.0
Date: Tue, 20 Oct 2026 02:36:51 +0000
Message-ID: <575127.c6282026758@nixpkgs.nixlore.dev>
In-Reply-To: <575127@nixpkgs.nixlore.dev>
References: <575127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575127#issuecomment-6282026758
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575127`
Commit: [`1b60540f6a73e895b99f305c3795b3767c9b4d00`](https://github.com/NixOS/nixpkgs/commit/1b60540f6a73e895b99f305c3795b3767c9b4d00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b60540f6a73e895b99f305c3795b3767c9b4d00..pull/575127/head))
Merge: [`f6b613a6d6404bfdd1b8d20dd001fac5ed6a5fa9`](https://github.com/NixOS/nixpkgs/commit/f6b613a6d6404bfdd1b8d20dd001fac5ed6a5fa9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39359283241/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l3sr5wg44c6xsqb56xgavx4h8ldkh19m-python3.13-pyjnius-1.9.0 \
  /nix/store/039rb298hqi2fi1zwa3a7pdjikzidldl-python3.14-pyjnius-1.9.0 \
  /nix/store/8b55h6n8iac3pmch4ggw7j5rvgkd6bl3-python3.14-pyjnius-1.9.0-dist \
  /nix/store/1mgihfdlqff1f683rw94hvzjp1sbrbhi-python3.13-pyjnius-1.9.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6mk0r3j3zpnm4jkg6z3pr8yibhp7g5cm-python3.14-pyjnius-1.9.0-dist \
  /nix/store/pbbpaj0rd0crm3l8np8m8z5qh6pj96ck-python3.14-pyjnius-1.9.0 \
  /nix/store/7bmm483n5g1ngik108ihf54jgszm2lgx-python3.13-pyjnius-1.9.0 \
  /nix/store/ssrsj79s7cmv3yy3b50gwhmidg6dba3j-python3.13-pyjnius-1.9.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/51z16k3s7lhvjms6q07bdb1cpg8j32qn-python3.13-pyjnius-1.9.0-dist \
  /nix/store/3i240fc3l9yhajpwk80fyn1a7fgsmm2i-python3.14-pyjnius-1.9.0-dist \
  /nix/store/n4bqm4fyhzf4pvysn3ll67wrxrkvl0ih-python3.14-pyjnius-1.9.0 \
  /nix/store/zgzs1mvjinsci3xrni22kyf3174mvgvc-python3.13-pyjnius-1.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pyjnius
- python314Packages.pyjnius

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pyjnius
- python313Packages.pyjnius

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pyjnius
- python314Packages.pyjnius
