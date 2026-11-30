From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-fireworks: 1.7.3 -> 1.8.0
Date: Mon, 30 Nov 2026 00:42:22 +0000
Message-ID: <595033.c7265506971@nixpkgs.nixlore.dev>
In-Reply-To: <595033@nixpkgs.nixlore.dev>
References: <595033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595033#issuecomment-7265506971
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595033`
Commit: [`cfb4751a249bbb02a9deb0a4279fc2ca207b1a65`](https://github.com/NixOS/nixpkgs/commit/cfb4751a249bbb02a9deb0a4279fc2ca207b1a65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cfb4751a249bbb02a9deb0a4279fc2ca207b1a65..pull/595033/head))
Merge: [`b02a3ed23246d5d6c837beae17bf2b2c2f364234`](https://github.com/NixOS/nixpkgs/commit/b02a3ed23246d5d6c837beae17bf2b2c2f364234)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46329157487/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hnsach1rjiqngk03xadkq7f758q2qpk6-python3.14-langchain-fireworks-1.8.0-dist \
  /nix/store/7pbv5sr3fvdg85k3dhfwdvq82mrfy7kn-python3.14-langchain-fireworks-1.8.0 \
  /nix/store/fz35imfnn0xn5fydi2dq5v3zgpmipa9g-python3.13-langchain-fireworks-1.8.0-dist \
  /nix/store/w3lvcf0939kba7sxya5y6sgvh4q7pzzd-python3.13-langchain-fireworks-1.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7fhc8b0y9cjyg4kljwyq2s50jbn1vj5b-python3.14-langchain-fireworks-1.8.0 \
  /nix/store/i3rr65hivpafh9h4zjkdx5m6z4ywlvll-python3.14-langchain-fireworks-1.8.0-dist \
  /nix/store/8hx3iqbps0x2gp6m432yd6ad68lx5wnq-python3.13-langchain-fireworks-1.8.0 \
  /nix/store/kzf76yclmhv8qwyhbc1xvqqxfmybsndx-python3.13-langchain-fireworks-1.8.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h4xmfb2x5kwydbgz54cc7jv8xgaq4bja-python3.13-langchain-fireworks-1.8.0-dist \
  /nix/store/ghwq32n2xs9afbmcqdn0xsdhcn12h0pk-python3.14-langchain-fireworks-1.8.0-dist \
  /nix/store/dd4n8wvylz2swizg973f77xl0yfmzsx5-python3.14-langchain-fireworks-1.8.0 \
  /nix/store/ar7f8ivyjzk9217l7hfi37lh43gqb6v0-python3.13-langchain-fireworks-1.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.langchain-fireworks
- python314Packages.langchain-fireworks

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.langchain-fireworks
- python313Packages.langchain-fireworks

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.langchain-fireworks
- python314Packages.langchain-fireworks
