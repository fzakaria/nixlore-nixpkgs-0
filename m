From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.huum: 0.8.3 -> 0.8.4
Date: Fri, 06 Nov 2026 01:35:29 +0000
Message-ID: <583688.c6674392574@nixpkgs.nixlore.dev>
In-Reply-To: <583688@nixpkgs.nixlore.dev>
References: <583688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583688#issuecomment-6674392574
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583688`
Commit: [`30f772b82aa99ec90ada37ecefeaa7ae3f7981e4`](https://github.com/NixOS/nixpkgs/commit/30f772b82aa99ec90ada37ecefeaa7ae3f7981e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30f772b82aa99ec90ada37ecefeaa7ae3f7981e4..pull/583688/head))
Merge: [`e0677bcea4c24e251f32cf260e8273957deae963`](https://github.com/NixOS/nixpkgs/commit/e0677bcea4c24e251f32cf260e8273957deae963)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42144236436/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i67qqg7ph0bs65xg26gwachl00jbbg61-python3.13-huum-0.8.4 \
  /nix/store/5v0rmg77fgb3qa2xmil5cib87vzsg2zd-python3.14-huum-0.8.4 \
  /nix/store/4ydwjwi6l35xdf4kvjza2iis7pslldrm-python3.13-huum-0.8.4-dist \
  /nix/store/phsqm5p42kssi4pqa23kjbbhqb316apf-python3.14-huum-0.8.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ywn8d7sfvcnhw7lfwj8cpman3v6yvyq-python3.14-huum-0.8.4 \
  /nix/store/32sma48f6hv93k25hnahxwkchf0kgzfb-python3.13-huum-0.8.4 \
  /nix/store/15p6vr847y8ki1gzh07fy4v2vp8ybmxs-python3.14-huum-0.8.4-dist \
  /nix/store/z71a22qdfavmr76gsm1db02hpxxwx3ba-python3.13-huum-0.8.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w7w1l6zkjwc6f0pyp0grhkpx8lah28ba-python3.13-huum-0.8.4-dist \
  /nix/store/wwvb9cc24qbd6c18yv1nc4qncq3vx13l-python3.14-huum-0.8.4 \
  /nix/store/psq933q387wf6vlm38lr52x28y7p1l0w-python3.14-huum-0.8.4-dist \
  /nix/store/lgf9lyv8zba0k29q3s05zj9q1dnsw2bd-python3.13-huum-0.8.4
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.huum

  :white_check_mark: 2 packages built:

- python314Packages.huum
- python313Packages.huum

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.huum

  :white_check_mark: 2 packages built:

- python314Packages.huum
- python313Packages.huum

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.huum
- python314Packages.huum
