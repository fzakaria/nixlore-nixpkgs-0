From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alejandra: 4.0.0 -> 4.1.0
Date: Mon, 19 Oct 2026 22:54:19 +0000
Message-ID: <575464.c6279137624@nixpkgs.nixlore.dev>
In-Reply-To: <575464@nixpkgs.nixlore.dev>
References: <575464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575464#issuecomment-6279137624
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575464`
Commit: [`cca021a37b10edf486aa53ef89c72001fccdf6d3`](https://github.com/NixOS/nixpkgs/commit/cca021a37b10edf486aa53ef89c72001fccdf6d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cca021a37b10edf486aa53ef89c72001fccdf6d3..pull/575464/head))
Merge: [`b5c24a679633d101cbce1755c5a542278ea4fe44`](https://github.com/NixOS/nixpkgs/commit/b5c24a679633d101cbce1755c5a542278ea4fe44)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39336833941/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1y2ca5nd18mr26jyjw7g8mm6wa661apg-alejandra-4.1.0 \
  /nix/store/kd5xm1p56fxqmb2ppp9bhskqbqg6c5j5-python3.13-mdformat-nix-alejandra-0.1.0 \
  /nix/store/9vdg70bzi6cfxnm0b6qjcbdp1a2k5gn9-python3.14-mdformat-nix-alejandra-0.1.0 \
  /nix/store/5ns9f3ifqb65qmcy407cwl3qr40apns0-python3.13-mdformat-nix-alejandra-0.1.0-dist \
  /nix/store/cg9b5zn2n25p5m5fswdpcp37illj7pc4-vscode-extension-kamadorueda-alejandra-1.0.0 \
  /nix/store/6zcksaac583yzc3qzzx57bklh9mk51rd-python3.14-mdformat-nix-alejandra-0.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ir5dc3hv6yz0mbhfpsck6i319zadij0x-python3.14-mdformat-nix-alejandra-0.1.0-dist \
  /nix/store/k0hzc0yigwmg06c5p4w54y38i0rn9wk1-python3.14-mdformat-nix-alejandra-0.1.0 \
  /nix/store/ay483s5zsspfpxn5aqkc7nqgv9nks9jn-vscode-extension-kamadorueda-alejandra-1.0.0 \
  /nix/store/s85gra5hx9c1j5rd7j7j6wjb159hsdhh-alejandra-4.1.0 \
  /nix/store/sh7zjr6ncfwmfwlz8z9h86vixfd0s6lv-python3.13-mdformat-nix-alejandra-0.1.0 \
  /nix/store/lmh3rc0mcdzakcqr1c8fp3j7hffhz7v2-python3.13-mdformat-nix-alejandra-0.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3j7m2jyblh0bsglrl9nz12473l12c54k-alejandra-4.1.0 \
  /nix/store/rxixyq3ig70bghzhxmkdjz4k1v9rfafc-python3.14-mdformat-nix-alejandra-0.1.0 \
  /nix/store/4csxlja49z5jfs0dsz8lawbqdc8zakxw-python3.14-mdformat-nix-alejandra-0.1.0-dist \
  /nix/store/bcm6rkhz13r5brq55f5982brs0v4hm1w-vscode-extension-kamadorueda-alejandra-1.0.0 \
  /nix/store/nx3vssf96hvp9ra4yzf8y1ifx5q11ih2-python3.13-mdformat-nix-alejandra-0.1.0-dist \
  /nix/store/94pssiqbqfnjxpslkdrs9wcf86cb4zj7-python3.13-mdformat-nix-alejandra-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- alejandra
- vscode-extensions.kamadorueda.alejandra
- python314Packages.mdformat-nix-alejandra
- python313Packages.mdformat-nix-alejandra

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- alejandra
- vscode-extensions.kamadorueda.alejandra
- python313Packages.mdformat-nix-alejandra
- python314Packages.mdformat-nix-alejandra

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- alejandra
- python313Packages.mdformat-nix-alejandra
- python314Packages.mdformat-nix-alejandra
- vscode-extensions.kamadorueda.alejandra
