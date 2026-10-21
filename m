From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 26.05 -> 26.10
Date: Wed, 21 Oct 2026 05:47:05 +0000
Message-ID: <570867.c6309042532@nixpkgs.nixlore.dev>
In-Reply-To: <570867@nixpkgs.nixlore.dev>
References: <570867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570867#issuecomment-6309042532
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570867`
Commit: [`862ab905a78cdbc2dae15cee8b019887c152c944`](https://github.com/NixOS/nixpkgs/commit/862ab905a78cdbc2dae15cee8b019887c152c944) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/862ab905a78cdbc2dae15cee8b019887c152c944..pull/570867/head))
Merge: [`e5cd7db05d320fea5bc13bcd4d8ff5d3444cd53b`](https://github.com/NixOS/nixpkgs/commit/e5cd7db05d320fea5bc13bcd4d8ff5d3444cd53b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39542545153/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/34fi3y2j5bn4z3xi9xgcgiiq66gfg4nd-python3.13-subliminal-2.8.0-dist \
  /nix/store/xrfn09571i071lf71xnx0b46v1nb99d4-vidcutter-6.0.5.3 \
  /nix/store/kj85m4jlbr84mx455mxj8j3885h7c9zy-aaxtomp3-1.3 \
  /nix/store/fx8dvb1md59356f32k531kcy6ncqxypc-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/9mq7h9qnl7d71n15ny5q4m6kilvh331h-python3.13-subliminal-2.8.0 \
  /nix/store/h8bjg9d0rz4wd1vlxykwibv0ya8aahd4-vidcutter-6.0.5.3-dist \
  /nix/store/ljaa1qdmcsflmqja3zpvilj53mmhwbcl-flexget-3.22.2 \
  /nix/store/mba045jqajr32nq79bd7lyvsv31crl0p-python3.14-knowit-0.6.1 \
  /nix/store/wy7d2xg73qwidi3kw9swcwnf5p6yq2zj-python3.13-knowit-0.6.1-dist \
  /nix/store/c8dvrign4w2cmdx737068szlhyylizp8-python3.14-subliminal-2.8.0-dist \
  /nix/store/7dmkka41yj21swiy4fhd23y5crmzp2xg-mpv-autosub-0-unstable-2021-06-29 \
  /nix/store/rq19mbid1a2fm43yg7l4lra0xcjdglwf-shoko-5.3.3 \
  /nix/store/2zy43wn9df3hk6265z8wns3z6kjcjlxn-flexget-3.22.2-dist \
  /nix/store/2988c6l1rzgn49p8sl75c3a8i3wrrx7m-python3.13-knowit-0.6.1 \
  /nix/store/v3n25kjmhplax1jci00s3zk0d9qn6kmr-python3.14-subliminal-2.8.0 \
  /nix/store/wyc0gh4hs0vzl1qy0cpba2gmi6rnmds1-python3.14-knowit-0.6.1-dist \
  /nix/store/05wr3kxammcjk25ix5qybz44nlfj4df2-mediainfo-26.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7v8pncigbrc1bq86diyckliwn6gbb8fd-python3.14-knowit-0.6.1 \
  /nix/store/lhvdhbhl5pbray6nk6j0sj362as3kivi-mediainfo-26.10 \
  /nix/store/5sx3zwr5g7rn80xcjlgg7vv5kk2v138w-flexget-3.22.2-dist \
  /nix/store/18i6n1l38h0c36xvgafk93lm4c6q8d7i-python3.13-knowit-0.6.1-dist \
  /nix/store/k1ydns03k0vax8jp9mm4sayypc80khcw-python3.14-knowit-0.6.1-dist \
  /nix/store/lvzy6wqvnh0jsxjcyp6nnvh5gmz9ayjd-vidcutter-6.0.5.3-dist \
  /nix/store/4mzpljl6pik1qkd4kf700i93wy8ayxd4-aaxtomp3-1.3 \
  /nix/store/gzxkarxsv96dydybjqi1p2bg1pxprsf7-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/5jjrimp90s0pav5q0bb7hq8y7g1fv5hm-python3.14-subliminal-2.8.0-dist \
  /nix/store/388jpxidjj6wd2mqcqi4rxcrbqq5p4a2-python3.13-knowit-0.6.1 \
  /nix/store/ng8hx1wjz3hykx8w6s4njvdnn9p0ins0-vidcutter-6.0.5.3 \
  /nix/store/xig3i0fdm66afxq9nv3m9db32z3wgvmf-python3.13-subliminal-2.8.0-dist \
  /nix/store/i88njqm6qwq1jj8s2a4vdm9db4gsbb9v-python3.13-subliminal-2.8.0 \
  /nix/store/awss2ciag4pjwasc0b58hc772vpcc9pd-flexget-3.22.2 \
  /nix/store/gczm9zydcp8ljx89g0xdxs3l5giv38g4-mpv-autosub-0-unstable-2021-06-29 \
  /nix/store/phy614giwwyd8lwnvwmj8fanyddgswwz-shoko-5.3.3 \
  /nix/store/h88sfn4llncjzwx8v102cvynbfmvpskx-python3.14-subliminal-2.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/slmdrkdlqlfvxxqhvnapdpsg0ih0iv3c-python3.14-knowit-0.6.1 \
  /nix/store/a5hy5cm4bwm1v4nmnpbgh9da6qhqs0sa-python3.14-knowit-0.6.1-dist \
  /nix/store/m9aikv24w22i5f2fk82ah0w0d3kwkmyh-mediainfo-26.10
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- upsies

  :white_check_mark: 11 packages built:

- fzf-preview
- mediainfo
- aaxtomp3
- python313Packages.knowit
- flexget
- python314Packages.knowit
- python314Packages.subliminal
- mpvScripts.autosub
- python313Packages.subliminal
- vidcutter
- shoko

---
### `aarch64-linux`

  :x: 1 package failed to build:

- upsies

  :white_check_mark: 11 packages built:

- fzf-preview
- mediainfo
- aaxtomp3
- python313Packages.knowit
- flexget
- python314Packages.knowit
- python314Packages.subliminal
- mpvScripts.autosub
- python313Packages.subliminal
- vidcutter
- shoko

---
### `aarch64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- aaxtomp3
- flexget
- fzf-preview
- mpvScripts.autosub
- python313Packages.knowit
- python313Packages.subliminal
- python314Packages.subliminal
- shoko
- upsies

  :white_check_mark: 2 packages built:

- mediainfo
- python314Packages.knowit
