From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: 1.10.2 -> 1.11.0
Date: Thu, 12 Nov 2026 15:01:39 +0000
Message-ID: <587123.c6827191000@nixpkgs.nixlore.dev>
In-Reply-To: <587123@nixpkgs.nixlore.dev>
References: <587123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587123#issuecomment-6827191000
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587123`
Commit: [`a8a351bb79222218a626502895912a14889e6899`](https://github.com/NixOS/nixpkgs/commit/a8a351bb79222218a626502895912a14889e6899) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a8a351bb79222218a626502895912a14889e6899..pull/587123/head))
Merge: [`6ac4e5637943dfa2bae88fd75a30753b98dbdcea`](https://github.com/NixOS/nixpkgs/commit/6ac4e5637943dfa2bae88fd75a30753b98dbdcea)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43242709024/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4vdggngwpsrffdpdk853103d5jj1ykrp-tlp-1.11.0 \
  /nix/store/f8nh6bv9i1q9g45nmzjzjikfgc9aamd4-tlp-pd-1.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mam24adckpimjxv3xwjq983qc6vg65wa-tlp-1.11.0 \
  /nix/store/h49pigpzaq6c9nq3hvzd93xk4vp19yah-tlp-pd-1.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- tlp
- tlp-pd

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- tlp
- tlp-pd
