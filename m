From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libskk: 1.1.0 -> 1.1.1
Date: Fri, 30 Oct 2026 17:26:07 +0000
Message-ID: <502129.c6529030659@nixpkgs.nixlore.dev>
In-Reply-To: <502129@nixpkgs.nixlore.dev>
References: <502129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502129#issuecomment-6529030659
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 502129 --eval local`
Commit: [`89e1fa734e5ac2b84f96b65c4c82a492ad3c6795`](https://github.com/NixOS/nixpkgs/commit/89e1fa734e5ac2b84f96b65c4c82a492ad3c6795) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89e1fa734e5ac2b84f96b65c4c82a492ad3c6795..pull/502129/head))
Merge: [`cdd22a6a3ac18571580f6f74a90c123b8d6b7235`](https://github.com/NixOS/nixpkgs/commit/cdd22a6a3ac18571580f6f74a90c123b8d6b7235)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41097201414/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7qzsfhkgh5662c3lk6gm66dkdqx2rh3f-fcitx5-skk-5.1.11 \
  /nix/store/svdhd3dry90xc8szs29bv2i37rp9yn1i-fcitx5-skk-5.1.11 \
  /nix/store/lc1gwgsy3cdqzqbx586dbcwz9b94a865-libskk-1.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/phlzk97yfigyipkcgf75m2gb4hwp3xyd-libskk-1.1.1 \
  /nix/store/0scqbnxf42y5bzgv91c76fj4bbaj99yq-fcitx5-skk-5.1.11 \
  /nix/store/q3jmi1njdhry9qcnkxsnvfgnrhgbspla-fcitx5-skk-5.1.11
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libskk
- fcitx5-skk
- qt6Packages.fcitx5-skk-qt (kdePackages.fcitx5-skk-qt)

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libskk
- qt6Packages.fcitx5-skk-qt (kdePackages.fcitx5-skk-qt)
- fcitx5-skk
