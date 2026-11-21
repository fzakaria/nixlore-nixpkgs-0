From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli-extensions.containerapp: 1.3.0b2 -> 1.3.0b6
Date: Sat, 21 Nov 2026 23:48:14 +0000
Message-ID: <591084.c7071115123@nixpkgs.nixlore.dev>
In-Reply-To: <591084@nixpkgs.nixlore.dev>
References: <591084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591084#issuecomment-7071115123
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591084`
Commit: [`098fcc277298fe20cd9fd5a129cd76478c660899`](https://github.com/NixOS/nixpkgs/commit/098fcc277298fe20cd9fd5a129cd76478c660899) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/098fcc277298fe20cd9fd5a129cd76478c660899..pull/591084/head))
Merge: [`d7d9be12ca9fe52d23e294e0a9174b06271e9330`](https://github.com/NixOS/nixpkgs/commit/d7d9be12ca9fe52d23e294e0a9174b06271e9330)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44962841459/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ibbgvb525jdk7yyvnzi3wa3w7pdzr7fy-python3.14-containerapp-1.3.0b6 \
  /nix/store/bhx4xv2n1gxrykgx53h81hb5bcckx6kn-python3.14-containerapp-1.3.0b6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2qzigdgf9lbjkjrqh5g2zv8yfhafzs1h-python3.14-containerapp-1.3.0b6 \
  /nix/store/mr5sr355pkwgbjp7mjmfz12wfa866lfc-python3.14-containerapp-1.3.0b6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hdnk7lb0kh2cj6d99qmqh2fidzikfqkz-python3.14-containerapp-1.3.0b6-dist \
  /nix/store/nqc6ikrl91l96kfg1k22ddyrpxqywiw7-python3.14-containerapp-1.3.0b6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- azure-cli-extensions.containerapp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- azure-cli-extensions.containerapp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- azure-cli-extensions.containerapp
