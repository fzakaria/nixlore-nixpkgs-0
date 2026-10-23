From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibmcloud-cli: 2.46.0 -> 2.47.1
Date: Fri, 23 Oct 2026 01:14:42 +0000
Message-ID: <560436.c6355007175@nixpkgs.nixlore.dev>
In-Reply-To: <560436@nixpkgs.nixlore.dev>
References: <560436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560436#issuecomment-6355007175
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560436`
Commit: [`fc6dafe1bf0cbe107beca574c3fb3c35dd61543e`](https://github.com/NixOS/nixpkgs/commit/fc6dafe1bf0cbe107beca574c3fb3c35dd61543e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc6dafe1bf0cbe107beca574c3fb3c35dd61543e..pull/560436/head))
Merge: [`e06d95ea83b13c37f7cde90189a44c82cea310a4`](https://github.com/NixOS/nixpkgs/commit/e06d95ea83b13c37f7cde90189a44c82cea310a4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39882564555/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6yszspqdjkhz3kfiipxi6pmy5z8bbavs-ibmcloud-cli-2.47.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5f4s15vprkxq6ma6g1a55kfxdyi29hvk-ibmcloud-cli-2.47.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9kl4myxp6pbf4jkaxbk3h273m2xm16cn-ibmcloud-cli-2.47.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ibmcloud-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ibmcloud-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ibmcloud-cli
