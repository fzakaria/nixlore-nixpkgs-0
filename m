From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ogen: 1.24.0 -> 1.27.0
Date: Sat, 14 Nov 2026 08:05:03 +0000
Message-ID: <587914.c6874275827@nixpkgs.nixlore.dev>
In-Reply-To: <587914@nixpkgs.nixlore.dev>
References: <587914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587914#issuecomment-6874275827
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587914`
Commit: [`74c0214e219cea5ac31bc65b9189506f7dc8b01f`](https://github.com/NixOS/nixpkgs/commit/74c0214e219cea5ac31bc65b9189506f7dc8b01f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74c0214e219cea5ac31bc65b9189506f7dc8b01f..pull/587914/head))
Merge: [`fe0e355b72f999f08e3e0dfed5d32cbf37c1dc12`](https://github.com/NixOS/nixpkgs/commit/fe0e355b72f999f08e3e0dfed5d32cbf37c1dc12)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43573668731/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hq9vq1g5a5c7lxw2dd4ykamhlbf8yz8p-ogen-1.25.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/28zz44xslsrlh4a8pfjwq007ydn3k7xc-ogen-1.25.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a6c1s8yixli4k7mfb0rpbhwwhgk3c0yf-ogen-1.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ogen

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ogen

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ogen
