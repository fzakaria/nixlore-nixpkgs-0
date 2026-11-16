From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resterm: 1.17.2 -> 1.18.2
Date: Mon, 16 Nov 2026 22:45:09 +0000
Message-ID: <589015.c6931650253@nixpkgs.nixlore.dev>
In-Reply-To: <589015@nixpkgs.nixlore.dev>
References: <589015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589015#issuecomment-6931650253
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589015`
Commit: [`4cc6972ea4bee1e10f13fea68ab29ff2c746c93e`](https://github.com/NixOS/nixpkgs/commit/4cc6972ea4bee1e10f13fea68ab29ff2c746c93e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4cc6972ea4bee1e10f13fea68ab29ff2c746c93e..pull/589015/head))
Merge: [`6fa8c42fa0cc71812ee915b444460d7cb9e4ab9d`](https://github.com/NixOS/nixpkgs/commit/6fa8c42fa0cc71812ee915b444460d7cb9e4ab9d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43969293339/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a4fhfwkfap2mkjw84fdr4b2lngyjwfns-resterm-1.18.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c2c83y8y83gpn58ivzhpfxy47qvk1ldf-resterm-1.18.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y7hr2rxr279gy68lrd30cm109cb3haqc-resterm-1.18.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- resterm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- resterm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- resterm
