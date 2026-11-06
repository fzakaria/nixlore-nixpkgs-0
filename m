From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaldi-native-fbank: 1.22.4 -> 1.22.5
Date: Fri, 06 Nov 2026 03:42:11 +0000
Message-ID: <583479.c6676265035@nixpkgs.nixlore.dev>
In-Reply-To: <583479@nixpkgs.nixlore.dev>
References: <583479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583479#issuecomment-6676265035
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583479`
Commit: [`9d6127c42a539ec155447f0213ea76ab95e3c3e3`](https://github.com/NixOS/nixpkgs/commit/9d6127c42a539ec155447f0213ea76ab95e3c3e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d6127c42a539ec155447f0213ea76ab95e3c3e3..pull/583479/head))
Merge: [`1d6277e06d6d73ea7fcc6a3805592185546f099b`](https://github.com/NixOS/nixpkgs/commit/1d6277e06d6d73ea7fcc6a3805592185546f099b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42150502012/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bxfzvsqc3pjwglzfgjr19dddmk3n3bvb-python3.13-kaldi-native-fbank-1.22.5-dist \
  /nix/store/jxva6lw2wa4hh0fa6afkqb1skj242c2h-python3.14-kaldi-native-fbank-1.22.5 \
  /nix/store/sgzh1gv31l6h4jid7gkcq3i88cvmjyp7-python3.14-kaldi-native-fbank-1.22.5-dist \
  /nix/store/9m3msx3c70r7dbbwsk4xy70224ak3ggz-python3.13-kaldi-native-fbank-1.22.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jwaxcy9hsvcgc0k3j03n3dxj81i1n0v8-python3.13-kaldi-native-fbank-1.22.5-dist \
  /nix/store/2zfchijpdd3n0d9zzfz3xirp6lbgvqh8-music-assistant-2.10.9-dist \
  /nix/store/gpxk03710yllrpmbjykiyr49bz4k8x7m-python3.13-kaldi-native-fbank-1.22.5 \
  /nix/store/vi26r9iah8i35gj1318df4jr43ny4240-python3.14-kaldi-native-fbank-1.22.5-dist \
  /nix/store/wc1f6qfs944k6lgxai0h096dh53l139z-music-assistant-2.10.9 \
  /nix/store/67g7dcn4w32znhy0c1m92r9ikhx5yp9p-python3.14-kaldi-native-fbank-1.22.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4sy0dpwy71f8qk584y4spsi1y2sam4xa-python3.13-kaldi-native-fbank-1.22.5 \
  /nix/store/1v7vs3vws6cqdc3sgrz0ssibrwvq88r7-python3.14-kaldi-native-fbank-1.22.5 \
  /nix/store/j2xpxy7m2x931sr8nvxlbfs2zvy4r5bb-python3.14-kaldi-native-fbank-1.22.5-dist \
  /nix/store/73baipwd8xhhq6ikx916lxmyfx0rx3fm-python3.13-kaldi-native-fbank-1.22.5-dist
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- music-assistant
- python313Packages.vllm
- vllm
- python313Packages.kserve
- python313Packages.torchrl

  :white_check_mark: 2 packages built:

- python313Packages.kaldi-native-fbank
- python314Packages.kaldi-native-fbank

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.kaldi-native-fbank
- python313Packages.kaldi-native-fbank
- music-assistant

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.kaldi-native-fbank
- python314Packages.kaldi-native-fbank
