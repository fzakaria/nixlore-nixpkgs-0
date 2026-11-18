From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yle-dl: 20261002 -> 20261106
Date: Wed, 18 Nov 2026 19:31:56 +0000
Message-ID: <589989.c6989316510@nixpkgs.nixlore.dev>
In-Reply-To: <589989@nixpkgs.nixlore.dev>
References: <589989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589989#issuecomment-6989316510
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589989`
Commit: [`a95f010f10b3cc71c448b7e5f2cc960c2b85d4c8`](https://github.com/NixOS/nixpkgs/commit/a95f010f10b3cc71c448b7e5f2cc960c2b85d4c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a95f010f10b3cc71c448b7e5f2cc960c2b85d4c8..pull/589989/head))
Merge: [`6ae6c2aec830bf1eecde17b6a0c9f48d4c6ed068`](https://github.com/NixOS/nixpkgs/commit/6ae6c2aec830bf1eecde17b6a0c9f48d4c6ed068)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44366927700/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wwpncpqnch3lc5jdnglrczkajhkdmdz9-yle-dl-20261106-dist \
  /nix/store/wqzy2b3khvk2cq362jwzfg6hjq3nryps-yle-dl-20261106
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p9sqsf76ba4g7fq3iagcjj5iwkz4w4n6-yle-dl-20261106 \
  /nix/store/4w1gfnhdf7zndfv1cmgxm3z3nlxbnli9-yle-dl-20261106-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b47ffwrrvj0sm446pn4hay97xl8nyj7w-yle-dl-20261106 \
  /nix/store/d0zwany30cdl6wcg0kilmjdjr7y5kby0-yle-dl-20261106-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yle-dl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yle-dl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yle-dl
