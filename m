From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paraview, vtk: add headless EGL rendering tests
Date: Sun, 25 Oct 2026 16:37:13 +0000
Message-ID: <578856.c6400266982@nixpkgs.nixlore.dev>
In-Reply-To: <578856@nixpkgs.nixlore.dev>
References: <578856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578856#issuecomment-6400266982
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 578856 --package paraview.tests.egl-render --package python3Packages.vtk.tests.egl-render --package vtk-full.tests.egl-render`
Commit: [`febfd103884ff406a14158cff359210632f32c2f`](https://github.com/NixOS/nixpkgs/commit/febfd103884ff406a14158cff359210632f32c2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/febfd103884ff406a14158cff359210632f32c2f..pull/578856/head))
Merge: [`fd4cccab56f8672e209fd0b7ffa3b2578c4f9018`](https://github.com/NixOS/nixpkgs/commit/fd4cccab56f8672e209fd0b7ffa3b2578c4f9018)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/40212258421

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-578856-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/m6gnz0mdryig6rz13pw4ir9mny76fp2b-paraview-test-egl-render \
  /nix/store/ssygrqkmirf5wdym0vgyd5qxsh3phalf-vtk-test-egl-render \
  /nix/store/l4nkp5q888fwb4dilsikc4f9fanx1c75-vtk-test-egl-render
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-578856-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/32sv8r7f4m8sq1k1i9akm8abc1lxprvy-paraview-test-egl-render \
  /nix/store/39p7n0p6jf6syih8d7993j2jqqjr4k0x-vtk-test-egl-render \
  /nix/store/m6p3jwxh598794zazn7fkcgn6ig3z02h-vtk-test-egl-render
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- paraview.tests.egl-render
- python3Packages.vtk.tests.egl-render
- vtk-full.tests.egl-render

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- paraview.tests.egl-render
- python3Packages.vtk.tests.egl-render
- vtk-full.tests.egl-render
