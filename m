From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: 1.14.6 -> 1.14.7
Date: Tue, 24 Nov 2026 20:35:02 +0000
Message-ID: <592691.c7143769387@nixpkgs.nixlore.dev>
In-Reply-To: <592691@nixpkgs.nixlore.dev>
References: <592691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592691#issuecomment-7143769387
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592691`
Commit: [`7e800d272cff283ef08464a449b386943bd13365`](https://github.com/NixOS/nixpkgs/commit/7e800d272cff283ef08464a449b386943bd13365) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e800d272cff283ef08464a449b386943bd13365..pull/592691/head))
Merge: [`25a7dbb61f655629ff3f25d913ec9960e7d19543`](https://github.com/NixOS/nixpkgs/commit/25a7dbb61f655629ff3f25d913ec9960e7d19543)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45480043158/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0kg8hcxmlnxn7pl8xb37gs8h42lh3ywj-talosctl-1.14.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ic1ikpb2nvndk6a6jvagvsmfpb50vd2c-talosctl-1.14.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gi60ds0lh655m64nzr5il941mv1ay1rg-talosctl-1.14.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- talosctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- talosctl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- talosctl
