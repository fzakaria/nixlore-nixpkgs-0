From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone-oss: 2.28.2 -> 2.28.3
Date: Fri, 27 Nov 2026 04:09:20 +0000
Message-ID: <593909.c7209565049@nixpkgs.nixlore.dev>
In-Reply-To: <593909@nixpkgs.nixlore.dev>
References: <593909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593909#issuecomment-7209565049
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593909`
Commit: [`a52a60078c18ee56061c5c3ae70b9dd5a59decf9`](https://github.com/NixOS/nixpkgs/commit/a52a60078c18ee56061c5c3ae70b9dd5a59decf9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a52a60078c18ee56061c5c3ae70b9dd5a59decf9..pull/593909/head))
Merge: [`04693b399b39539dc6458180ee1ba872f8497eea`](https://github.com/NixOS/nixpkgs/commit/04693b399b39539dc6458180ee1ba872f8497eea)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45937263045/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n2srarvn7yd9mi1qdlpxb6jck6hlr0bs-drone.io-oss-2.28.3 \
  /nix/store/qrylazw80hvgih4c2rq3lval6wv5j7px-drone.io-2.28.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/86l60081vp46qhvmqc9qpjm8lk6ma8ig-drone.io-2.28.3 \
  /nix/store/mqhvns8j5nnq3zdkx9qz3wn9vsq2f0d9-drone.io-oss-2.28.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/spp8hbvwaccgrf5868kgnvz7pa8363i7-drone.io-2.28.3 \
  /nix/store/rr5j6ha81y26y66nydz0shjs950ix1b4-drone.io-oss-2.28.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- drone-oss
- drone

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- drone-oss
- drone

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- drone
- drone-oss
