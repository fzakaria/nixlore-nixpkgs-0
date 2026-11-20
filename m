From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgig: 4.6.0 -> 4.6.1
Date: Fri, 20 Nov 2026 21:46:36 +0000
Message-ID: <590188.c7051391738@nixpkgs.nixlore.dev>
In-Reply-To: <590188@nixpkgs.nixlore.dev>
References: <590188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590188#issuecomment-7051391738
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590188`
Commit: [`7cf205dd7c509ce38de3e4e7464e916013a5d080`](https://github.com/NixOS/nixpkgs/commit/7cf205dd7c509ce38de3e4e7464e916013a5d080) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7cf205dd7c509ce38de3e4e7464e916013a5d080..pull/590188/head))
Merge: [`4fa3b5403e1e90f5379da4ae3511019a63f6219c`](https://github.com/NixOS/nixpkgs/commit/4fa3b5403e1e90f5379da4ae3511019a63f6219c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44818351763/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rq3bpy2lnr57889jjygs4xz8ahvnc2m3-gigedit-1.2.1 \
  /nix/store/vanfmrh84q86x1vn11w78z2yf1yiyksq-qsampler-1.0.3 \
  /nix/store/5li1pzvic6lc9m21qxqz0rn3hxi6l5x3-linuxsampler-2.3.1 \
  /nix/store/izw8va2222844qnm8ay5zf61c7q1vn9q-lmms-1.2.2-unstable-2026-04-21 \
  /nix/store/snvkzfh6zqs2mi2vdf1p4f81kjgvwg9q-libgig-4.6.1 \
  /nix/store/hajm1j3p37skpkcaa92qdcmfccbzbzsv-lmms-1.2.2-unstable-2026-04-21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vs4nchvdgi8kqg909m6pgi03q7lwczs0-qsampler-1.0.3 \
  /nix/store/800mspjhdpp0z78df3w945343jwgwkhp-lmms-1.2.2-unstable-2026-04-21 \
  /nix/store/waxxshvbgz54aa8fskiv8pbf7q5q1h72-libgig-4.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- libgig
- linuxsampler
- gigedit
- qsampler
- lmms
- lmms-full

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- linuxsampler
- gigedit

  :white_check_mark: 3 packages built:

- libgig
- qsampler
- lmms
