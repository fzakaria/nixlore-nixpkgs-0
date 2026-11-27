From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changedetection-io: 0.70.3 -> 0.70.4
Date: Fri, 27 Nov 2026 10:36:51 +0000
Message-ID: <593964.c7216096895@nixpkgs.nixlore.dev>
In-Reply-To: <593964@nixpkgs.nixlore.dev>
References: <593964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593964#issuecomment-7216096895
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593964`
Commit: [`0e649fc7a77d7b7f860b062eab644b29f428cc8b`](https://github.com/NixOS/nixpkgs/commit/0e649fc7a77d7b7f860b062eab644b29f428cc8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e649fc7a77d7b7f860b062eab644b29f428cc8b..pull/593964/head))
Merge: [`84d75b0f1abcd30b931eae9a71315f74825b6cce`](https://github.com/NixOS/nixpkgs/commit/84d75b0f1abcd30b931eae9a71315f74825b6cce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45982383305/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6i6v6qwp2vbbr5zw2baks0rrixwkpd5p-changedetection-io-0.70.4-dist \
  /nix/store/zjbxh9rcr6kfb3dc016qry01mml36126-changedetection-io-0.70.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vmar237pqdam28zvlyaq0gqn2rh7qfwl-changedetection-io-0.70.4 \
  /nix/store/7lqhcq2rrjp5kw9bnks4qln67wx3ycx6-changedetection-io-0.70.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xvxwvipka5vlnp3118z4p0d3plb5b1nn-changedetection-io-0.70.4 \
  /nix/store/p4q5xz1xf55fg5mcngprck9ds2z3b6x7-changedetection-io-0.70.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- changedetection-io

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- changedetection-io

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- changedetection-io
