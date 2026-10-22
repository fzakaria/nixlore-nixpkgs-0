From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unrtf: 0.21.10 -> 0.21.14
Date: Thu, 22 Oct 2026 05:25:05 +0000
Message-ID: <573100.c6333440669@nixpkgs.nixlore.dev>
In-Reply-To: <573100@nixpkgs.nixlore.dev>
References: <573100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573100#issuecomment-6333440669
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573100`
Commit: [`b5d612431d86d9d941a6b450b8bf18b089efbe43`](https://github.com/NixOS/nixpkgs/commit/b5d612431d86d9d941a6b450b8bf18b089efbe43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5d612431d86d9d941a6b450b8bf18b089efbe43..pull/573100/head))
Merge: [`c568fe90f43c1445862baea5645d12cc83b2416f`](https://github.com/NixOS/nixpkgs/commit/c568fe90f43c1445862baea5645d12cc83b2416f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39439171652/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yar3r86dnsbypnvam4rnyjf0b0g80s5m-recoll-krunner-1.43.9 \
  /nix/store/x5in5g44iyi0z5x5ff00lrw337j65yv1-recoll-kio-1.43.9 \
  /nix/store/r7zjgx25qcjdn3x32s8wfkq4fqqv2ic5-recoll-1.43.9 \
  /nix/store/bicbalyzmf2nfkwah8pcwasdhrl1xmam-unrtf-0.21.12 \
  /nix/store/pflyxz56p5prdkp15rnj3pk3lzyg9m6z-recoll-1.43.9 \
  /nix/store/2cmg606xi3dps9z7p8f42ma3i4mwxsjy-recoll-1.43.9 \
  /nix/store/016hjl9pfl8mvxhkanmwqh4dbpaw2gy3-earlybird-4.6.1 \
  /nix/store/j2dgc25209v64izjndh6jvz1713fys0m-unrtf-0.21.12-man \
  /nix/store/4h3flnaqgv51d9xv2hqk5jqxfn6kyi2r-rlama-0.1.39
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6r1pas3i435a0kym1b3m7kcgnpkhy6ld-unrtf-0.21.12 \
  /nix/store/i9b6bbjj845v9h32i63nyn59kg80pmzn-earlybird-4.6.1 \
  /nix/store/5w4dcpqisgzmjldmf9sw68r5y266547i-unrtf-0.21.12-man \
  /nix/store/i75b2hrcnbyxxpm5yd6mkrn48v54n6ki-recoll-kio-1.43.9 \
  /nix/store/y8pf65knz0y9v4lmk4xisix3ijvk2dbr-recoll-1.43.9 \
  /nix/store/fvny5fjwzfwxdl8jqj7171qvx85cggcv-rlama-0.1.39 \
  /nix/store/bkckaz2hgz4w9v654xylhy9nynf794i0-recoll-krunner-1.43.9 \
  /nix/store/zdwnclzbpxi6nj5f0jg6vqx571078s37-recoll-1.43.9 \
  /nix/store/hirwram338clcnmmhcs8k4v5nv3ymrm9-recoll-1.43.9
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- earlybird
- recoll (python314Packages.recoll)
- python313Packages.recoll
- recoll-nox
- rlama
- unrtf
- recoll-kio
- recoll-krunner

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- earlybird
- recoll (python314Packages.recoll)
- python313Packages.recoll
- recoll-nox
- rlama
- unrtf
- recoll-kio
- recoll-krunner

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- earlybird
- rlama
- unrtf
