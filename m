From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] yaziPlugins: update on 2026-08-20
Date: Fri, 21 Aug 2026 03:58:08 +0000
Message-ID: <554809.c5365009906@nixpkgs.nixlore.dev>
In-Reply-To: <554809@nixpkgs.nixlore.dev>
References: <554809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554809#issuecomment-5365009906
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 554809`
Commit: [`0632fa316f70c8fc8b5a3cb4c63ffc6bd6299591`](https://github.com/NixOS/nixpkgs/commit/0632fa316f70c8fc8b5a3cb4c63ffc6bd6299591) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0632fa316f70c8fc8b5a3cb4c63ffc6bd6299591..pull/554809/head))
Merge: [`b30e765d5c6023b98c88ad3e2a27f0a48e84411b`](https://github.com/NixOS/nixpkgs/commit/b30e765d5c6023b98c88ad3e2a27f0a48e84411b)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/32445007614/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/dz1r8y8j14xcq04ab1vfdqzh9zxfhm5z-git.yazi-0-unstable-2026-08-19 \
  /nix/store/j7z5750z3fqbl9vw7rrf0jnabybi50s0-vcs-files.yazi-0-unstable-2026-08-18 \
  /nix/store/mq2v34jcplhb89w8zizbz8zanvxwd51a-piper.yazi-0-unstable-2026-08-18 \
  /nix/store/fpjikmymk8r4kbld4pgdkzbvrkgppr18-full-border.yazi-0-unstable-2026-08-18 \
  /nix/store/wkcrv1l1kz0plqrsxr49qrw7bciqwa6j-toggle-pane.yazi-0-unstable-2026-08-18 \
  /nix/store/mk1dzr2gyj1x4nmxfazadpjx6vb09y1c-ouch.yazi-0.7.1 \
  /nix/store/ddljkiwi8c8pkzf9l38a08sia3ppc547-split-tabs.yazi-0-unstable-2026-08-18 \
  /nix/store/43z49qb59b27bs2z2hd57wgmai411dwi-chmod.yazi-0-unstable-2026-08-19 \
  /nix/store/wxkd6wiahyks1dvkq5wskvzlgpqn37vc-easyjump.yazi-3.0.0 \
  /nix/store/n9scw1298m0726ij8sxz8hnimfb1nwfp-diff.yazi-0-unstable-2026-08-18 \
  /nix/store/4mlj722zi4s4x7wvs2myhdi8n8iwf55y-starship.yazi-0-unstable-2026-08-17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1gp9nas4ssakjvgqa4k6nhyd2snkb42r-ouch.yazi-0.7.1 \
  /nix/store/hh1kniymcy11a1sqvq4c908jldrwd7my-piper.yazi-0-unstable-2026-08-18 \
  /nix/store/zhncvr8bvnc7iv5iqyjq0c05nbpxc0km-git.yazi-0-unstable-2026-08-19 \
  /nix/store/z8hlkq1bg9cs77szmn5x7d53w3lnf98h-chmod.yazi-0-unstable-2026-08-19 \
  /nix/store/h94dwgnkr45ijkm76igj4b3rs9wr80y2-split-tabs.yazi-0-unstable-2026-08-18 \
  /nix/store/6djln0kw2nl4yw4k21vin90bsz46c09y-full-border.yazi-0-unstable-2026-08-18 \
  /nix/store/pwlzw87sd1n3vkin2h45cz4kfn4pkb7d-vcs-files.yazi-0-unstable-2026-08-18 \
  /nix/store/f32fxw68zrydbcv468wy81xjbjxcn7za-easyjump.yazi-3.0.0 \
  /nix/store/acgg909zs3lcyyqbq4cvv9gn6lamjrlc-diff.yazi-0-unstable-2026-08-18 \
  /nix/store/hlzh12ncpk923wfn7dm0wvdb7fnsxr2b-toggle-pane.yazi-0-unstable-2026-08-18 \
  /nix/store/4181glmymchp4in61w57nqqp9ib31vw9-starship.yazi-0-unstable-2026-08-17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/mav561vl1wr912zr709j75l26rrbk3s7-ouch.yazi-0.7.1 \
  /nix/store/ld0g3chn5rlhlyqp876n3frz3j462jbh-git.yazi-0-unstable-2026-08-19 \
  /nix/store/c20n5w203464immx1nkgaf2568fx4n8p-full-border.yazi-0-unstable-2026-08-18 \
  /nix/store/l3iqp367i2cirdpahqpkd8gpzkfk7saf-easyjump.yazi-3.0.0 \
  /nix/store/scdvqvpnnigjvn00kv721kkv9jb3libm-chmod.yazi-0-unstable-2026-08-19 \
  /nix/store/j4zjv0akdragagddcwn6npszyakf8m36-vcs-files.yazi-0-unstable-2026-08-18 \
  /nix/store/7zrrxywb7rxk5dfhh3q9bify1iklxch7-diff.yazi-0-unstable-2026-08-18 \
  /nix/store/wgxip2dz0c12wv41ddvcpbw5xa8wpjb8-mactag.yazi-0-unstable-2026-08-18 \
  /nix/store/j5z1mrd5klri440wbjiq6m9c77yqjs98-split-tabs.yazi-0-unstable-2026-08-18 \
  /nix/store/299yk7kc1d89f0ghnn2bhnlllbgp61qd-starship.yazi-0-unstable-2026-08-17 \
  /nix/store/89v1mcdy75rpi868c33a1d2c0glj0zv7-toggle-pane.yazi-0-unstable-2026-08-18 \
  /nix/store/770sr30i72f7v7vngv8ggp5gbrbh8kbs-piper.yazi-0-unstable-2026-08-18
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- yaziPlugins.chmod
- yaziPlugins.diff
- yaziPlugins.easyjump
- yaziPlugins.full-border
- yaziPlugins.git
- yaziPlugins.ouch
- yaziPlugins.piper
- yaziPlugins.split-tabs
- yaziPlugins.starship
- yaziPlugins.toggle-pane
- yaziPlugins.vcs-files

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- yaziPlugins.chmod
- yaziPlugins.diff
- yaziPlugins.easyjump
- yaziPlugins.full-border
- yaziPlugins.git
- yaziPlugins.ouch
- yaziPlugins.piper
- yaziPlugins.split-tabs
- yaziPlugins.starship
- yaziPlugins.toggle-pane
- yaziPlugins.vcs-files

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- yaziPlugins.chmod
- yaziPlugins.diff
- yaziPlugins.easyjump
- yaziPlugins.full-border
- yaziPlugins.git
- yaziPlugins.mactag
- yaziPlugins.ouch
- yaziPlugins.piper
- yaziPlugins.split-tabs
- yaziPlugins.starship
- yaziPlugins.toggle-pane
- yaziPlugins.vcs-files
