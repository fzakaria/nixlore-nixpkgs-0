From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookorbit: 3.8.0 -> 3.9.0
Date: Sun, 22 Nov 2026 00:09:43 +0000
Message-ID: <591023.c7071357411@nixpkgs.nixlore.dev>
In-Reply-To: <591023@nixpkgs.nixlore.dev>
References: <591023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591023#issuecomment-7071357411
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591023`
Commit: [`332e6251ab4709571e137b99814e6fe4255948d8`](https://github.com/NixOS/nixpkgs/commit/332e6251ab4709571e137b99814e6fe4255948d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/332e6251ab4709571e137b99814e6fe4255948d8..pull/591023/head))
Merge: [`230e15ebcafca9896008ebc0ba2892b9a3d3c834`](https://github.com/NixOS/nixpkgs/commit/230e15ebcafca9896008ebc0ba2892b9a3d3c834)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44963623826/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rdrdcpir5kgbr6ydvpk3iwdp3hga4rc3-bookorbit-3.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r5qyx2sl82l55df17lklp6lxam7aps35-bookorbit-3.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5w7byi79v49x299sss9si3pyqf9m8pv9-bookorbit-3.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bookorbit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bookorbit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bookorbit
