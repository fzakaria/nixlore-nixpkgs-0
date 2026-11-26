From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homer: 26.11.2 -> 26.11.4
Date: Thu, 26 Nov 2026 05:44:11 +0000
Message-ID: <592808.c7183758299@nixpkgs.nixlore.dev>
In-Reply-To: <592808@nixpkgs.nixlore.dev>
References: <592808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592808#issuecomment-7183758299
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592808`
Commit: [`50baaf0504dd76550695086a53aece6568498b90`](https://github.com/NixOS/nixpkgs/commit/50baaf0504dd76550695086a53aece6568498b90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50baaf0504dd76550695086a53aece6568498b90..pull/592808/head))
Merge: [`6c962a653ba61514b030cb2b335dc5d571ffd401`](https://github.com/NixOS/nixpkgs/commit/6c962a653ba61514b030cb2b335dc5d571ffd401)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45752052942/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/axbsxyidhj01kl885cy0gxw4jk9jih4a-homer-26.11.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3gq7fgk6ik7zgrfxb1612ql9zadvczn9-homer-26.11.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0szdvkxh82zwmn3095mdnvk196pixa1x-homer-26.11.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- homer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- homer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- homer
