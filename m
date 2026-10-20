From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplib: 0.58.0 -> 0.66.0
Date: Tue, 20 Oct 2026 17:50:35 +0000
Message-ID: <572331.c6297424082@nixpkgs.nixlore.dev>
In-Reply-To: <572331@nixpkgs.nixlore.dev>
References: <572331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572331#issuecomment-6297424082
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572331`
Commit: [`f955454f1dd7b11d21148058b961c1fd37780f88`](https://github.com/NixOS/nixpkgs/commit/f955454f1dd7b11d21148058b961c1fd37780f88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f955454f1dd7b11d21148058b961c1fd37780f88..pull/572331/head))
Merge: [`a40f18d69fbb305bbb3cfd57560a1bb40c97b242`](https://github.com/NixOS/nixpkgs/commit/a40f18d69fbb305bbb3cfd57560a1bb40c97b242)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39462026498/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bhgjhk4y7g7drhslhr8sqmwy84bdy5pl-zeal-0.9.1 \
  /nix/store/k9cpklcfqp68w8ykl5qxm8g99b546r4f-shadps4-0.20.0 \
  /nix/store/frc1i1qp8wa531p8vf4ai3r9wkjr6zgr-httplib-0.60.1 \
  /nix/store/aixfr2rj1mi5d2z63fk59zn35ni5vxmr-azahar-2126.2 \
  /nix/store/cvwy9zm0z3s211kwz3g02vr02v7msb6y-descent3-1.5.0-beta-unstable-2026-09-16 \
  /nix/store/ryalllyj88lvpr1c9x009rna519avvxp-beammp-launcher-2.8.1 \
  /nix/store/jlkccd69jyk9pzsn7spn0qz0487v22mm-shadps4-qtlauncher-0-unstable-2026-10-14 \
  /nix/store/raadn00cq7g904cn77hh8b2npm0llq24-descent3-unwrapped-1.5.0-beta-unstable-2026-09-16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3qs0y4nldj51flnpjm6zj1gwhvh5n57i-httplib-0.60.1 \
  /nix/store/5gfsnr14gjivl70zawkc0if2ay43pd9v-zeal-0.9.1 \
  /nix/store/naz557fk2fb5dqd564a75v3p3xmmp31h-descent3-1.5.0-beta-unstable-2026-09-16 \
  /nix/store/ydp7mwfflprr1jnj80vmma5r0h4nf12h-azahar-2126.2 \
  /nix/store/li2fnzwxyglvanfc99ndqb0df661vi24-descent3-unwrapped-1.5.0-beta-unstable-2026-09-16 \
  /nix/store/4winca0n6bn6pg2vk5qbsb7assp1a3pa-beammp-launcher-2.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6z89n3k2mra6piskfk8j44jfg06prvwr-httplib-0.60.1 \
  /nix/store/nzf89k7bna7wn0ka17jb7fw439ns0iv6-zeal-0.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- beammp-launcher
- descent3-unwrapped
- httplib
- descent3
- shadps4
- shadps4-qtlauncher
- zeal
- azahar

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- beammp-launcher
- descent3-unwrapped
- httplib
- descent3
- azahar
- zeal

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- azahar

  :white_check_mark: 2 packages built:

- httplib
- zeal
