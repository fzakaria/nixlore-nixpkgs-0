From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turso: 0.8.3 -> 0.8.4
Date: Mon, 30 Nov 2026 22:50:50 +0000
Message-ID: <595630.c7294379902@nixpkgs.nixlore.dev>
In-Reply-To: <595630@nixpkgs.nixlore.dev>
References: <595630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595630#issuecomment-7294379902
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595630`
Commit: [`f674a2fb8ba0723f5229242ce4919a0b099dc331`](https://github.com/NixOS/nixpkgs/commit/f674a2fb8ba0723f5229242ce4919a0b099dc331) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f674a2fb8ba0723f5229242ce4919a0b099dc331..pull/595630/head))
Merge: [`7c45d17fd5bfe4d6e32447b42569ed50700cba01`](https://github.com/NixOS/nixpkgs/commit/7c45d17fd5bfe4d6e32447b42569ed50700cba01)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46522026734/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yp4kzv3hghwgls3w1azmafia2kfrxzxx-turso-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lzzchlki55bm2f2rpf24bgk40kmcdcb2-turso-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kjh7lzbyqh4q4blgq76rjag4iljbawii-turso-0.8.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- turso

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- turso

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- turso
