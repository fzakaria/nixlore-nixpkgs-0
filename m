From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: update on 2026-05-20
Date: Wed, 20 May 2026 15:07:19 +0000
Message-ID: <521976.c4499742116@nixpkgs.nixlore.dev>
In-Reply-To: <521976@nixpkgs.nixlore.dev>
References: <521976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521976#issuecomment-4499742116
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521976`
Commit: [`87ee589252de448a097822128fb9330aef12b910`](https://github.com/NixOS/nixpkgs/commit/87ee589252de448a097822128fb9330aef12b910) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87ee589252de448a097822128fb9330aef12b910..pull/521976/head))
Merge: [`fdc7b64c3dcb712dbe84afc2970df95a5205c18b`](https://github.com/NixOS/nixpkgs/commit/fdc7b64c3dcb712dbe84afc2970df95a5205c18b)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/26171122623

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521976-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/dhnp06lq3bvpidnfgvnpr3nvfffk5rx5-bypass.yazi-0-unstable-2026-05-17 \
  /nix/store/gw7wc22a6x74na8xwbd9paavwwdii13z-clipboard.yazi-0-unstable-2026-05-20 \
  /nix/store/prcffmww9mvnyp538kfyfgx7027yyr0n-full-border.yazi-0-unstable-2026-05-13 \
  /nix/store/9dacbr57l9hdwdmfwhj686cb3wj87ga1-git.yazi-0-unstable-2026-05-09 \
  /nix/store/35mdj0lxk1ik3hqyn0kh7jkjfgbhxxpm-mediainfo.yazi-0-unstable-2026-05-19 \
  /nix/store/bjgyg60qqn00kv28p95wranfi94d9lgf-mount.yazi-0-unstable-2026-05-09 \
  /nix/store/jpqh7hfvax4v1814g9lm5v1y8nk9j0r1-split-tabs.yazi-0-unstable-2026-05-17
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521976-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/l5i8xvicgdc2pzzrssfbbz7ida9n5wn0-bypass.yazi-0-unstable-2026-05-17 \
  /nix/store/2r78fq9fsj0a1yzpfqhfv2y97xyic5bb-clipboard.yazi-0-unstable-2026-05-20 \
  /nix/store/srb9z6nzj53ffjdpgmyfw03rxahkakq1-full-border.yazi-0-unstable-2026-05-13 \
  /nix/store/d2w9i6b9krasn93hszm2dwibd6dv9xqa-git.yazi-0-unstable-2026-05-09 \
  /nix/store/apygxv50ynaw1dgcn1x3mvybd020kz6s-mediainfo.yazi-0-unstable-2026-05-19 \
  /nix/store/sqkrzxfy35bw63av9khdrzl4ycg5z634-mount.yazi-0-unstable-2026-05-09 \
  /nix/store/r98vjx4sng6fr7c4sv4imnprvkj0pljg-split-tabs.yazi-0-unstable-2026-05-17
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521976-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/mqvijpgc5jxii6v97kdaj8x642fbgvxr-bypass.yazi-0-unstable-2026-05-17 \
  /nix/store/ck1k2carh2g9w2fj95lmifsyfhivh362-clipboard.yazi-0-unstable-2026-05-20 \
  /nix/store/l7hpc06vivf0s5jpnk5zdifppslas83k-full-border.yazi-0-unstable-2026-05-13 \
  /nix/store/2drpr0g8y4sagf5jygdiy08i9j1v8h14-git.yazi-0-unstable-2026-05-09 \
  /nix/store/fn53381x47x6405sf8d6yas78jcbdlsv-mediainfo.yazi-0-unstable-2026-05-19 \
  /nix/store/0w9b1ngicjqxl11gwp640n5iwl6g4233-mount.yazi-0-unstable-2026-05-09 \
  /nix/store/19mgiya36w6x2774i1fzbbw700sbv9k4-split-tabs.yazi-0-unstable-2026-05-17
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521976-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/y76zkzppbm4bwzxmlr0fcsgbhj4g86bw-bypass.yazi-0-unstable-2026-05-17 \
  /nix/store/r0riwivxsq7r6mcirx8v5p07h1nwgnys-clipboard.yazi-0-unstable-2026-05-20 \
  /nix/store/k8c49psg5a54i2i8x4n01i6mymvkf3ql-full-border.yazi-0-unstable-2026-05-13 \
  /nix/store/vdi66ssppxx1xzz273gwlnrckfd3fxn8-git.yazi-0-unstable-2026-05-09 \
  /nix/store/2vg2pahxafiqclnh0vf0g7qnbyzi0nm1-mediainfo.yazi-0-unstable-2026-05-19 \
  /nix/store/qb9q4563clv6rl3wdgmh9cblkmr9vx7f-mount.yazi-0-unstable-2026-05-09 \
  /nix/store/6cvsawz58678c3864sbq0jnsbfpbs8m2-split-tabs.yazi-0-unstable-2026-05-17
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- yaziPlugins.bypass
- yaziPlugins.clipboard
- yaziPlugins.full-border
- yaziPlugins.git
- yaziPlugins.mediainfo
- yaziPlugins.mount
- yaziPlugins.split-tabs

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- yaziPlugins.bypass
- yaziPlugins.clipboard
- yaziPlugins.full-border
- yaziPlugins.git
- yaziPlugins.mediainfo
- yaziPlugins.mount
- yaziPlugins.split-tabs

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- yaziPlugins.bypass
- yaziPlugins.clipboard
- yaziPlugins.full-border
- yaziPlugins.git
- yaziPlugins.mediainfo
- yaziPlugins.mount
- yaziPlugins.split-tabs

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- yaziPlugins.bypass
- yaziPlugins.clipboard
- yaziPlugins.full-border
- yaziPlugins.git
- yaziPlugins.mediainfo
- yaziPlugins.mount
- yaziPlugins.split-tabs
