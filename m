From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rolldown: 1.3.2 -> 1.3.4
Date: Sun, 29 Nov 2026 07:02:28 +0000
Message-ID: <594839.c7252222344@nixpkgs.nixlore.dev>
In-Reply-To: <594839@nixpkgs.nixlore.dev>
References: <594839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594839#issuecomment-7252222344
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594839`
Commit: [`ea769a6fd0183fec1772b5f3cf9cf98a920a8e48`](https://github.com/NixOS/nixpkgs/commit/ea769a6fd0183fec1772b5f3cf9cf98a920a8e48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea769a6fd0183fec1772b5f3cf9cf98a920a8e48..pull/594839/head))
Merge: [`70f259709fbbf34aae76b3b21adbd469f8af70c5`](https://github.com/NixOS/nixpkgs/commit/70f259709fbbf34aae76b3b21adbd469f8af70c5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46231443907/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2802lm9790ma38s80wdc92kp84qwlspw-rolldown-1.3.4 \
  /nix/store/vd53b3df3da65px4ab5hzh9zmchs9d90-openclaw-2026.10.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xad64aakiak1k67k6aqrlh3fawbmawr8-rolldown-1.3.4 \
  /nix/store/rsv6s4b3iwga1q7hr5n4imsicmghwvkk-openclaw-2026.10.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r3f8kzz1sfa4dl4bbv28zf6axq48addn-openclaw-2026.10.5 \
  /nix/store/dmb8dz3ah9zwiby1am5djq2n8niwxj2h-rolldown-1.3.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rolldown
- openclaw

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- rolldown
- openclaw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- openclaw
- rolldown
