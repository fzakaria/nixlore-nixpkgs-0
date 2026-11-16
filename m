From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaugePlugins.xml-report: 0.5.2 -> 1.0.3
Date: Mon, 16 Nov 2026 22:33:44 +0000
Message-ID: <589009.c6931411329@nixpkgs.nixlore.dev>
In-Reply-To: <589009@nixpkgs.nixlore.dev>
References: <589009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589009#issuecomment-6931411329
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589009`
Commit: [`8573d383d24710a3e4b25319d447e03d2c9ac7cb`](https://github.com/NixOS/nixpkgs/commit/8573d383d24710a3e4b25319d447e03d2c9ac7cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8573d383d24710a3e4b25319d447e03d2c9ac7cb..pull/589009/head))
Merge: [`0bcff824bb4485218563566b5465c37adcbc3bb2`](https://github.com/NixOS/nixpkgs/commit/0bcff824bb4485218563566b5465c37adcbc3bb2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43969890257/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vhb9gwkjr6w8a759wagp7bb8wp83z3jk-gauge-plugin-xml-report-1.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/glkybkczlzala7b2a6qswvg7c7bfbswf-gauge-plugin-xml-report-1.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5bwzim67gxb1z4ydlzrx8vjm274vndlf-gauge-plugin-xml-report-1.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gaugePlugins.xml-report

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gaugePlugins.xml-report

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gaugePlugins.xml-report
