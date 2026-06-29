From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] comlsldd: init at 0-unstable-2026-06-27
Date: Mon, 29 Jun 2026 21:22:28 +0000
Message-ID: <536218.c4837176521@nixpkgs.nixlore.dev>
In-Reply-To: <536218@nixpkgs.nixlore.dev>
References: <536218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536218#issuecomment-4837176521
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536218`
Commit: [`c3ebf4da23441d9b4fdc9baba7f8ad72cd66d306`](https://github.com/NixOS/nixpkgs/commit/c3ebf4da23441d9b4fdc9baba7f8ad72cd66d306) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c3ebf4da23441d9b4fdc9baba7f8ad72cd66d306..pull/536218/head))
Merge: [`17dd0a7d31868442bf84b30e686b6c0d053fea5c`](https://github.com/NixOS/nixpkgs/commit/17dd0a7d31868442bf84b30e686b6c0d053fea5c)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/28402899093/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/jfwc49x5xpcrv8hvp3jrl0dilhx8hrlm-python3.13-pylsl-1.18.1 \
  /nix/store/dmjcjfshg1g62j2llli0fjc4lkxnnppm-python3.14-pylsl-1.18.1-dist \
  /nix/store/wvva3cngqzfl540wb6sfm3dzk4ags816-liblsl-1.17.5-unstable-TEMPORARY \
  /nix/store/mwq6k4vgzf0ynnjn6a5zk4npj6zzwshm-comlsldd-0-unstable-2026-06-29-debug \
  /nix/store/mrddjxiw7dka7rl5qbpd7r7cd2gp1gqi-liblsl-1.17.5-unstable-TEMPORARY-debug \
  /nix/store/y8kic3zs9471544n6pk9rz8ic4rj4srz-python3.14-pylsl-1.18.1 \
  /nix/store/4md9irh1ax8scfxrs7c6d72q86pv0wrh-python3.13-pylsl-1.18.1-dist \
  /nix/store/p12y26sni3c9gmh1r5w12f3r9i7zycm1-comlsldd-0-unstable-2026-06-29
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/sf6q9znr3np4l24ww44z16hh4dvmgd4h-comlsldd-0-unstable-2026-06-29-debug \
  /nix/store/75y08f0v7yp46ab7qn63wsn7fw53iwcp-liblsl-1.17.5-unstable-TEMPORARY \
  /nix/store/3cqjhc2gjd51xf4idvksbd0akqlyj6kf-python3.14-pylsl-1.18.1 \
  /nix/store/i89q2yfg3lb9ycq7aggayf3qkvq1k7w0-python3.13-pylsl-1.18.1 \
  /nix/store/wz218nv97syka6l5lyyclhrkipanm14p-python3.13-pylsl-1.18.1-dist \
  /nix/store/q8wjln4f5xxf6z09267jsiix2yrbqidp-python3.14-pylsl-1.18.1-dist \
  /nix/store/6yzbxavpkkr9sk5ahdhysv7nr7q0i1yr-comlsldd-0-unstable-2026-06-29 \
  /nix/store/llgzy1fq51xxin4bzk0szibjc59a5z4f-liblsl-1.17.5-unstable-TEMPORARY-debug
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/yvyh5vdvwjw3mc2s9fviwic45wjcvshj-python3.13-pylsl-1.18.1 \
  /nix/store/lahjclgi4q7pvg3ymj6h21gwrhyr4s53-comlsldd-0-unstable-2026-06-29 \
  /nix/store/dlgq89hm61419gnw9sljm4ncm3s05dl4-python3.14-pylsl-1.18.1-dist \
  /nix/store/7flyqyq1psky1snykijzlb54mf8lsvrl-python3.14-pylsl-1.18.1 \
  /nix/store/ifz319f82x5bh0vq3gx29npkq3jw63vc-liblsl-1.17.5-unstable-TEMPORARY \
  /nix/store/4x6v6h6bgxzi117rv0ysryvdg3aayd1l-python3.13-pylsl-1.18.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/pwj2fjvh71fiybcm2h1v8db1h90j39nv-python3.14-pylsl-1.18.1-dist \
  /nix/store/kd76q06ax9hkpks0fkydkza7iw2vansj-comlsldd-0-unstable-2026-06-29 \
  /nix/store/n8qf5l33br497jc3l1jqgzpki0f4ihab-python3.14-pylsl-1.18.1 \
  /nix/store/3rdq13wniqjf159l69zdydzyi6f4wvp5-python3.13-pylsl-1.18.1-dist \
  /nix/store/bss8qq4wvk3xkh9r7gp9jzjpkvmn2pdc-liblsl-1.17.5-unstable-TEMPORARY \
  /nix/store/sc52dcnhhssg1l133zlgpwbjbcs83p2a-python3.13-pylsl-1.18.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- comlsldd
- liblsl
- python313Packages.pylsl
- python314Packages.pylsl

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- comlsldd
- liblsl
- python313Packages.pylsl
- python314Packages.pylsl

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- comlsldd
- liblsl
- python313Packages.pylsl
- python314Packages.pylsl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- comlsldd
- liblsl
- python313Packages.pylsl
- python314Packages.pylsl
