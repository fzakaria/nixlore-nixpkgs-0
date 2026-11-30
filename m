From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-cli: 2.0.0 -> 2.0.1
Date: Mon, 30 Nov 2026 00:07:28 +0000
Message-ID: <595192.c7264987714@nixpkgs.nixlore.dev>
In-Reply-To: <595192@nixpkgs.nixlore.dev>
References: <595192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595192#issuecomment-7264987714
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595192`
Commit: [`9526afcfc9734d76c642aefecc1a2a1a43076ce8`](https://github.com/NixOS/nixpkgs/commit/9526afcfc9734d76c642aefecc1a2a1a43076ce8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9526afcfc9734d76c642aefecc1a2a1a43076ce8..pull/595192/head))
Merge: [`e99010f14261c585ee0caf2bbad6d56324fe0144`](https://github.com/NixOS/nixpkgs/commit/e99010f14261c585ee0caf2bbad6d56324fe0144)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46326097501/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bbxcry3gzxrzxr7vp84zil00kjf2nkdq-stalwart-cli-2.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sqw9s3sjwsmp42knsdhpzh2p06y1gp33-stalwart-cli-2.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1a8shkd91sj6b4i57f309hch0r5qcp5v-stalwart-cli-2.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stalwart-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stalwart-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stalwart-cli
