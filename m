From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uftp: 5.0.3 -> 5.0.4
Date: Sun, 25 Oct 2026 00:53:16 +0000
Message-ID: <576389.c6391636990@nixpkgs.nixlore.dev>
In-Reply-To: <576389@nixpkgs.nixlore.dev>
References: <576389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576389#issuecomment-6391636990
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576389`
Commit: [`73cb1b07a2c1c1872f16bc5798ed17cd94b92728`](https://github.com/NixOS/nixpkgs/commit/73cb1b07a2c1c1872f16bc5798ed17cd94b92728) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/73cb1b07a2c1c1872f16bc5798ed17cd94b92728..pull/576389/head))
Merge: [`8aa98c09394030a16066dbe3b5f41f288c547681`](https://github.com/NixOS/nixpkgs/commit/8aa98c09394030a16066dbe3b5f41f288c547681)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40147840330/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0imh82d81qfl8iiib22z9916vrhb6izy-uftp-5.0.4-man \
  /nix/store/98i4xawin0ar7wnc6lp9l4c1kjivsz4b-uftp-5.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8mm33rj2mxaqnvn5yq0z4arr7mahwcgi-uftp-5.0.4-man \
  /nix/store/km0gcbydzr4s12a18y8rfs0z4vwjxgnp-uftp-5.0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hksai53sxy4npiir5x2775n4xlfkk17d-uftp-5.0.4 \
  /nix/store/jglv2l13qhmf66lvpmpaij44rddz70z3-uftp-5.0.4-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uftp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uftp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uftp
