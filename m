From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-markdown: 0.5.3 -> 0.5.4
Date: Sun, 25 Oct 2026 09:08:59 +0000
Message-ID: <578282.c6395767674@nixpkgs.nixlore.dev>
In-Reply-To: <578282@nixpkgs.nixlore.dev>
References: <578282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578282#issuecomment-6395767674
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578282`
Commit: [`e978ff3ca30cddfce035e58ae749f1c265d39047`](https://github.com/NixOS/nixpkgs/commit/e978ff3ca30cddfce035e58ae749f1c265d39047) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e978ff3ca30cddfce035e58ae749f1c265d39047..pull/578282/head))
Merge: [`05fed7f9ba23b05e2331cac9bcbd10244c67a787`](https://github.com/NixOS/nixpkgs/commit/05fed7f9ba23b05e2331cac9bcbd10244c67a787)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40177980984/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lpjhwrbfb7hxq6xsx2bpsc7asmhk96m2-evil-helix-20250915 \
  /nix/store/1ss23cm3lsskzqr68a0m0hag101j3m4l-python3.14-tree-sitter-markdown-0.5.4-dist \
  /nix/store/45hwpq35yyv3yxmsdm3xpj455qlz9k12-helix-25.07.1 \
  /nix/store/652b45dliffigh6is99h17pahvij9g2w-python3.13-tree-sitter-markdown-0.5.4-dist \
  /nix/store/q5mxlc8qhsmdllkx0xrhvaqd0d65lq6i-python3.13-tree-sitter-markdown-0.5.4 \
  /nix/store/1cdmbwz7d79iq8adpal8p80a12if5fh3-steelix-0-unstable-2026-10-18 \
  /nix/store/iv2jmh1pppbf4pacsxr1i3il8dwvaq0c-python3.14-tree-sitter-markdown-0.5.4 \
  /nix/store/65cc8cl8yvq5yidp3z9l0m09cj3xy8f8-tree-sitter-markdown-0.5.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rjcgsxd98h5ljaa5w61jqnpxkjpbb1z9-tree-sitter-markdown-0.5.4 \
  /nix/store/vq7w74chzhg56k940x24yn3g088kv54d-python3.13-tree-sitter-markdown-inline-0.5.3-dist \
  /nix/store/lblp72jxz3imdqrpg5r7sdn8nqw4paiw-python3.14-tree-sitter-markdown-inline-0.5.3-dist \
  /nix/store/lg39p8n9hy00h4sgp43af77cppisnqh3-python3.14-tree-sitter-markdown-0.5.4-dist \
  /nix/store/442bh8rip8qr16pjhj1v3in9q1l28i83-python3.14-tree-sitter-markdown-inline-0.5.3 \
  /nix/store/vl6ijcg7pzv0ld2yg51i0mill0m3gxza-tree-sitter-markdown_inline-0.5.3 \
  /nix/store/s7857aic9a69niqrgrycp92szrxlmvh5-python3.14-tree-sitter-markdown-0.5.4 \
  /nix/store/q4lby4lf8dbm76cx5xr65qsqi8s6yl2l-steelix-0-unstable-2026-10-18 \
  /nix/store/c46la5c3wxvjdpajv14d1xvz524pswlx-diffsitter-0.8.4 \
  /nix/store/qib4ii4xrrlg42f59pavvyb9dh4nrjjc-evil-helix-20250915 \
  /nix/store/60imlfqvm6sw5nx6gyr7zaglhnkmlgkw-python3.13-tree-sitter-markdown-0.5.4 \
  /nix/store/cbwgcvcbgcnd139rs2jvysrmxv34zyf9-helix-25.07.1 \
  /nix/store/zp6s1vc87bghdcdmfhc3pk1as2219k72-python3.13-tree-sitter-markdown-inline-0.5.3 \
  /nix/store/rxj8i8cv8gz37ckkwbzq2vsmzidyslz3-python3.13-tree-sitter-markdown-0.5.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4gywyfp8ijk26driainaq4fdc0lnsjwi-python3.13-tree-sitter-markdown-0.5.4 \
  /nix/store/xpg2bxcrszrr6n74zk80k3045j45kfz5-tree-sitter-markdown_inline-0.5.3 \
  /nix/store/vm3saih3jalkalrp1ajm92hbpvmlp2xg-helix-25.07.1 \
  /nix/store/gpw1nli0p2vc615cwcdbpys6va3wh3l0-steelix-0-unstable-2026-10-18 \
  /nix/store/7rp2cdqnwql741b3m7a5gfd03z8v3bni-evil-helix-20250915 \
  /nix/store/m75mqnfd59lfh5p5lap0jyk1s8dimykl-python3.14-tree-sitter-markdown-inline-0.5.3-dist \
  /nix/store/9fqmhq8irzvamfpi0p7iryvgpvzsq2w0-diffsitter-0.8.4 \
  /nix/store/paw582yr5xs2jzbyxm05d6yvdx721cs5-python3.14-tree-sitter-markdown-inline-0.5.3 \
  /nix/store/2xznmd174gjn3x0s16nkqsbmv8wv907v-python3.13-tree-sitter-markdown-0.5.4-dist \
  /nix/store/1i8sl55b5qlnx0fgndq1rlms4n0qcfyn-python3.14-tree-sitter-markdown-0.5.4 \
  /nix/store/qza5906wclrycjdcpdcd6xqgkn8m463r-python3.13-tree-sitter-markdown-inline-0.5.3 \
  /nix/store/frkwyrib9zwag4s64yzy5ll5sm2sxxfd-python3.13-tree-sitter-markdown-inline-0.5.3-dist \
  /nix/store/wq30vzm44g9b69dha4gifdcrmzsbyczm-python3.14-tree-sitter-markdown-0.5.4-dist \
  /nix/store/afcknvflxnxz020ab7k3cxjp3cw6qwqj-tree-sitter-markdown-0.5.4
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- diffsitter
- python314Packages.tree-sitter-grammars.tree-sitter-markdown-inline
- tree-sitter-grammars.tree-sitter-markdown-inline
- python313Packages.tree-sitter-grammars.tree-sitter-markdown-inline

  :white_check_mark: 6 packages built:

- evil-helix
- helix
- python314Packages.tree-sitter-grammars.tree-sitter-markdown
- python313Packages.tree-sitter-grammars.tree-sitter-markdown
- tree-sitter-grammars.tree-sitter-markdown
- steelix

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- helix
- evil-helix
- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-markdown
- python313Packages.tree-sitter-grammars.tree-sitter-markdown-inline
- python314Packages.tree-sitter-grammars.tree-sitter-markdown
- tree-sitter-grammars.tree-sitter-markdown
- tree-sitter-grammars.tree-sitter-markdown-inline
- python314Packages.tree-sitter-grammars.tree-sitter-markdown-inline
- steelix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-markdown
- python313Packages.tree-sitter-grammars.tree-sitter-markdown-inline
- python314Packages.tree-sitter-grammars.tree-sitter-markdown
- python314Packages.tree-sitter-grammars.tree-sitter-markdown-inline
- steelix
- tree-sitter-grammars.tree-sitter-markdown
- tree-sitter-grammars.tree-sitter-markdown-inline
