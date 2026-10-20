From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-call: 0.26.1 -> 0.28.0
Date: Tue, 20 Oct 2026 11:07:37 +0000
Message-ID: <573792.c6289478044@nixpkgs.nixlore.dev>
In-Reply-To: <573792@nixpkgs.nixlore.dev>
References: <573792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573792#issuecomment-6289478044
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573792`
Commit: [`e0685119a24e31bfe6b14afda8089f12c56106b0`](https://github.com/NixOS/nixpkgs/commit/e0685119a24e31bfe6b14afda8089f12c56106b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0685119a24e31bfe6b14afda8089f12c56106b0..pull/573792/head))
Merge: [`b4997c37ef657286a39883bd83bf0ce50836c017`](https://github.com/NixOS/nixpkgs/commit/b4997c37ef657286a39883bd83bf0ce50836c017)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39411467755/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xl7295s44kknxpqrz40zd2p66l5837fd-element-call-0.28.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v3abrsjdk9kvdr0bjwfhbxhbhrwchwgw-element-call-0.28.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wchjxyr5aapyfw6gq5ipndf5vpmmr0gv-element-call-0.28.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- element-call

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- element-call

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- element-call
