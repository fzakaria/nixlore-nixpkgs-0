From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.dolphin: 0-unstable-2026-10-29 -> 0-unstable-2026-11-11
Date: Mon, 16 Nov 2026 22:15:21 +0000
Message-ID: <588983.c6931008143@nixpkgs.nixlore.dev>
In-Reply-To: <588983@nixpkgs.nixlore.dev>
References: <588983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588983#issuecomment-6931008143
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588983`
Commit: [`4ae7a027e0402fe9949d74748eae6ba31f4e083b`](https://github.com/NixOS/nixpkgs/commit/4ae7a027e0402fe9949d74748eae6ba31f4e083b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ae7a027e0402fe9949d74748eae6ba31f4e083b..pull/588983/head))
Merge: [`103ad120cc8fc9ca37432b5c4ea48cc9b85ac2a3`](https://github.com/NixOS/nixpkgs/commit/103ad120cc8fc9ca37432b5c4ea48cc9b85ac2a3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43958247296/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/51qp1xb624zj8cfafgwabrg2m8067lb6-retroarch-with-cores-1.22.2 \
  /nix/store/0640r7zb6rbmyv6w1p3swihwclyvrh1b-retroarch-with-cores-1.22.2 \
  /nix/store/dks02ixzbvih35349ry26ryhscxzzfaq-libretro-dolphin-0-unstable-2026-11-11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jb1pkz6ci3mw1bi16z0zzya97058g8vz-libretro-dolphin-0-unstable-2026-11-11 \
  /nix/store/m7nr6xj54fzklhliypr5i8fdxh487csq-retroarch-with-cores-1.22.2 \
  /nix/store/n5izr2qqcg23n3qs4cr2rvzkif9i0cl1-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.dolphin
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.dolphin
- retroarch-free
- retroarch-full
