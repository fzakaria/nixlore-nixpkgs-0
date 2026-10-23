From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opencc: 1.4.1 -> 1.4.2
Date: Fri, 23 Oct 2026 06:24:40 +0000
Message-ID: <556345.c6358874542@nixpkgs.nixlore.dev>
In-Reply-To: <556345@nixpkgs.nixlore.dev>
References: <556345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556345#issuecomment-6358874542
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 556345`
Commit: [`b749b7b9e12946f50a9a08926416d1f220c61faf`](https://github.com/NixOS/nixpkgs/commit/b749b7b9e12946f50a9a08926416d1f220c61faf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b749b7b9e12946f50a9a08926416d1f220c61faf..pull/556345/head))
Merge: [`893eeccdaabe8ccf1bdfa38e10628e8de6ead2f7`](https://github.com/NixOS/nixpkgs/commit/893eeccdaabe8ccf1bdfa38e10628e8de6ead2f7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39910994853/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d5frwbxris20bcnxr5crb9vhc2744rx5-python3.14-opencc-1.4.2-dist \
  /nix/store/vw72sy5lkrx7j6xs2d7vm9y4p9mdf289-python3.14-opencc-1.4.2 \
  /nix/store/brz0p6wf7qlz7398g6jahcj8334cx25g-python3.13-opencc-1.4.2-dist \
  /nix/store/r6f7f9bnddg46wpiw07xc6kkz6svcvrh-python3.13-opencc-1.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3lsbs30sqzai80mmr471b1fbd7lwnnyl-python3.14-opencc-1.4.2-dist \
  /nix/store/p345mmaldlq6mzmcwghfgbprbdk45fbl-python3.13-opencc-1.4.2 \
  /nix/store/8cfqxs431k0zaw73qfrdr5cvhh0alnyx-python3.13-opencc-1.4.2-dist \
  /nix/store/znz4cp6sx4hll2a3v2pwis1kbjz5dkvh-python3.14-opencc-1.4.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/59vv4zrrgpv4fw9rfflg93zfzyp3dlzk-python3.14-opencc-1.4.2 \
  /nix/store/g3hwdy48sh695ri0jp9xhyz371j18rmk-python3.14-opencc-1.4.2-dist \
  /nix/store/kg2ywhqinm6ymfbbc3fpr9v396wln8yv-python3.13-opencc-1.4.2 \
  /nix/store/40zmgr15cba8gcv0fh25wqh6hc01imy6-python3.13-opencc-1.4.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.opencc
- python314Packages.opencc

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.opencc
- python314Packages.opencc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.opencc
- python314Packages.opencc
