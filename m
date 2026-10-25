From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-tenants: 3.14.0 -> 4.1.3
Date: Sun, 25 Oct 2026 06:39:04 +0000
Message-ID: <573379.c6394472139@nixpkgs.nixlore.dev>
In-Reply-To: <573379@nixpkgs.nixlore.dev>
References: <573379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573379#issuecomment-6394472139
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 573379`
Commit: [`f7f9b9a6585f736acafdc25244ecc8e25fdbc061`](https://github.com/NixOS/nixpkgs/commit/f7f9b9a6585f736acafdc25244ecc8e25fdbc061) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7f9b9a6585f736acafdc25244ecc8e25fdbc061..pull/573379/head))
Merge: [`3beb9da82cb3c7f0ff5c6f033734de68ced52ff8`](https://github.com/NixOS/nixpkgs/commit/3beb9da82cb3c7f0ff5c6f033734de68ced52ff8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40168750884/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n13p3k45zmgs06rdclz0p43v1s5mvwsz-python3.14-django-tenants-4.0.1-dist \
  /nix/store/3q7sshqd6b2b4dxhmjcgq3wxppxga40a-python3.13-django-tenants-4.0.1 \
  /nix/store/yqji0f310yz8n8r487740nl95f6s6728-python3.14-django-tenants-4.0.1 \
  /nix/store/bf42yf2ljjnhhcym032svnzhqdqzbpri-python3.13-django-tenants-4.0.1-dist \
  /nix/store/bcbhmni4gm0wx5hjk01l4pm53dz7lhaj-authentik-2026.5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m8xx1pc8fg86gygx6wx16m0rbwnzvwz7-python3.14-django-tenants-4.0.1 \
  /nix/store/868bcdil69mih82jr5gn370drzbzhsf6-python3.13-django-tenants-4.0.1 \
  /nix/store/46vg5f6m2rsp7z44zx7l1va3rh515hp5-python3.14-django-tenants-4.0.1-dist \
  /nix/store/hncrc0awvjl64ni595gr3d4a4qrh6a70-authentik-2026.5.6 \
  /nix/store/kflvs3h8xcqj2x58s6mkb888yq1z68hp-python3.13-django-tenants-4.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/haaldpwkg0jvk1vcmypn2m7nr1hq4bh4-python3.13-django-tenants-4.0.1 \
  /nix/store/421x5dic7bjf8d5bnvb3861m9q0ir1iq-python3.14-django-tenants-4.0.1 \
  /nix/store/2yzpfanjvcf1j7c89z9v287w5h128i4h-python3.13-django-tenants-4.0.1-dist \
  /nix/store/ivd35ld3zd93yss107zpjam6rra06qhm-python3.14-django-tenants-4.0.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.django-tenants
- python313Packages.django-tenants
- authentik

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.django-tenants
- python313Packages.django-tenants
- authentik

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-tenants
- python314Packages.django-tenants
