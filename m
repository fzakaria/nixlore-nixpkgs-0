From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kingfisher: 2.19.0 -> 2.20.0
Date: Sat, 28 Nov 2026 13:09:43 +0000
Message-ID: <594542.c7239737733@nixpkgs.nixlore.dev>
In-Reply-To: <594542@nixpkgs.nixlore.dev>
References: <594542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594542#issuecomment-7239737733
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594542`
Commit: [`29ade6a078d87d817ef34d70a909afad136386da`](https://github.com/NixOS/nixpkgs/commit/29ade6a078d87d817ef34d70a909afad136386da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29ade6a078d87d817ef34d70a909afad136386da..pull/594542/head))
Merge: [`e4b52c3ae5d185417165a859367dcb8e3c988ce9`](https://github.com/NixOS/nixpkgs/commit/e4b52c3ae5d185417165a859367dcb8e3c988ce9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46143263217/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k47kgzsai6ssv6kiv48yyafc6xzq6341-kingfisher-2.20.0 \
  /nix/store/vpwaih4sv0pgaf1s5kwqhi6lmyfcfycz-prowler-5.52.0-dist \
  /nix/store/vcqjqlybjvrdjy18zi9mxdymqwr4yj4s-prowler-5.52.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/09fsbgy7xl92kyf7ky76qsf6yrmwmlxc-prowler-5.52.0 \
  /nix/store/zjws245qfaljfd364aykayigpbcddwry-kingfisher-2.20.0 \
  /nix/store/1f4wpkk26fj6z00hlqqqj2bbanh6lr2y-prowler-5.52.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xwnlz7bix6ikgqgh8kns51qf858gifs0-prowler-5.52.0-dist \
  /nix/store/6dnncgfzmcc1awx6dhdfglh9zhmjwyhd-prowler-5.52.0 \
  /nix/store/cyibvv4vzzz3m0dxr0i32y3wga95y9ls-kingfisher-2.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kingfisher
- prowler

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- kingfisher
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- kingfisher
- prowler
