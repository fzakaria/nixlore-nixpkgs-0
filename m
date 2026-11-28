From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socket_wrapper: 1.5.2 -> 1.5.3
Date: Sat, 28 Nov 2026 02:51:47 +0000
Message-ID: <594411.c7232641604@nixpkgs.nixlore.dev>
In-Reply-To: <594411@nixpkgs.nixlore.dev>
References: <594411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594411#issuecomment-7232641604
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594411`
Commit: [`288e0f614696a259c96c580000a064d54afdf9d9`](https://github.com/NixOS/nixpkgs/commit/288e0f614696a259c96c580000a064d54afdf9d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/288e0f614696a259c96c580000a064d54afdf9d9..pull/594411/head))
Merge: [`3b620de2c98da137a11754cb18b81b0f7fbd1309`](https://github.com/NixOS/nixpkgs/commit/3b620de2c98da137a11754cb18b81b0f7fbd1309)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46099149333/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wqgw45jif0y66a6nklx0wb8bvi0s7yix-socket_wrapper-1.5.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bi0573rpf0a6n78ddsbxkjr7wym2kf11-socket_wrapper-1.5.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nzf4mcvplyhgrxwk3wrdks9qwyzjwi87-socket_wrapper-1.5.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- socket_wrapper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- socket_wrapper

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- socket_wrapper
