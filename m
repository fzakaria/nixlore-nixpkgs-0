From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-server: 2.14.7 -> 2.15.2
Date: Thu, 22 Oct 2026 01:25:49 +0000
Message-ID: <567130.c6330421575@nixpkgs.nixlore.dev>
In-Reply-To: <567130@nixpkgs.nixlore.dev>
References: <567130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567130#issuecomment-6330421575
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567130`
Commit: [`355ae3625ad420996c8bfac068aa61112fec7402`](https://github.com/NixOS/nixpkgs/commit/355ae3625ad420996c8bfac068aa61112fec7402) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/355ae3625ad420996c8bfac068aa61112fec7402..pull/567130/head))
Merge: [`4128fdb069e2c0df8fb3e9bba1ec92c2fa2fbeae`](https://github.com/NixOS/nixpkgs/commit/4128fdb069e2c0df8fb3e9bba1ec92c2fa2fbeae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39694720986/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/70jwlx5qjvkn3c47f895kvbq06zkcpkm-python3.13-nats-py-2.15.0 \
  /nix/store/inggx2x9mgq84x7k4x147w4njvhdxvw4-nats-server-2.15.1 \
  /nix/store/vfqlabwn4g7zqsnqlwwqhmjyy9r6pa1g-python3.14-nats-py-2.15.0-dist \
  /nix/store/swxgs2376m5yimbj64xmcdj0w2bdvbhs-python3.14-nats-py-2.15.0 \
  /nix/store/r2bmw2c2pdpn8fnvr6vd2w4w4z8q8w8y-python3.13-nats-py-2.15.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/apszk14sc73h7l3fnr32zhxl9yfs4pli-python3.14-nats-py-2.15.0 \
  /nix/store/1fk9cvpli88l95isr2qfkmcjyk62wmzn-nats-server-2.15.1 \
  /nix/store/vqjijc7wwsw0f8jlh873mxb4ablynnlv-python3.14-nats-py-2.15.0-dist \
  /nix/store/jyi1clzabspj3pq4isr3rfr7cq9ddb9n-python3.13-nats-py-2.15.0-dist \
  /nix/store/k28h6hlbpdqdz4k1qzmsxaw497j8dpwg-python3.13-nats-py-2.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2f5b73jwpfxjh6ypwxvib7jv6qg8xq2g-nats-server-2.15.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- nats-server
- python313Packages.nats-py
- python314Packages.nats-py

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- nats-server
- python313Packages.nats-py
- python314Packages.nats-py

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.nats-py
- python314Packages.nats-py

  :white_check_mark: 1 package built:

- nats-server
