From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxslim: 0.1.93 -> 0.1.95
Date: Sun, 25 Oct 2026 15:25:56 +0000
Message-ID: <523217.c6399495349@nixpkgs.nixlore.dev>
In-Reply-To: <523217@nixpkgs.nixlore.dev>
References: <523217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523217#issuecomment-6399495349
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 523217`
Commit: [`e34389d281c133c34941121021bf0bd9bdc6a693`](https://github.com/NixOS/nixpkgs/commit/e34389d281c133c34941121021bf0bd9bdc6a693) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e34389d281c133c34941121021bf0bd9bdc6a693..pull/523217/head))
Merge: [`2aa64cde4f06e670a9c28e1eb771df190c413b2d`](https://github.com/NixOS/nixpkgs/commit/2aa64cde4f06e670a9c28e1eb771df190c413b2d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40201031393/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g3z3ib5pc90s6xvisdqs2vla9rdsw65z-python3.14-onnxslim-0.1.95 \
  /nix/store/2asjzmirdh3r1m3msgs2f7lmq3piqvlg-python3.13-amd-quark-0.11.1 \
  /nix/store/lr8zbzgwdrqr1g3j2xxizrk7shka8s7r-python3.14-onnxslim-0.1.95-dist \
  /nix/store/gilh2bdj3hphvkvy8mn9n66c6rr4mxk1-python3.13-amd-quark-0.11.1-dist \
  /nix/store/f4vs5gsx1n8z48gbnswinsf4aqp5xzmi-python3.13-onnxslim-0.1.95-dist \
  /nix/store/827ln3i1sfsfc0iydr63h5z7kb10dry4-python3.14-amd-quark-0.11.1 \
  /nix/store/nw1n1wy4l4zl3p71881yym56rk08vn2j-python3.13-onnxslim-0.1.95 \
  /nix/store/9xhs6xkzk1v990l4lwcc920yh91d5hz0-python3.14-amd-quark-0.11.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y728gv7wcynx8ia44nvpfcn0g05zhdpc-python3.14-onnxslim-0.1.95 \
  /nix/store/7234c1k0gxdm62vakxc5yyrmvwrvpjgj-python3.13-amd-quark-0.11.1 \
  /nix/store/35g3cvmiy3qdwky0f1mdv7ni7nim2gr7-python3.14-amd-quark-0.11.1-dist \
  /nix/store/9fzsw6dfqkfqrjw0rgxs7ar202306zyg-python3.14-onnxslim-0.1.95-dist \
  /nix/store/xwjgfbdasnlh82ggr06x0c8ndby96f58-python3.13-amd-quark-0.11.1-dist \
  /nix/store/18av40syd6jihx724rkdm4n11kamy2hg-python3.13-onnxslim-0.1.95 \
  /nix/store/dpnfmn0xamnpqcsbw8j1rf48v126rnbq-python3.13-onnxslim-0.1.95-dist \
  /nix/store/y6lsp58zwxhywqhx7ks5raqw328ak3v8-python3.14-amd-quark-0.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8mx5khlmsi7ifm9lnn30ixj2kgjcp9kn-python3.13-onnxslim-0.1.95-dist \
  /nix/store/s7id1a5mhpj5wm3qjk7kvb2w49plyz7k-python3.14-onnxslim-0.1.95-dist \
  /nix/store/ldsbwvjlb4pvnd7grikmnjh8jqxpa59q-python3.14-onnxslim-0.1.95 \
  /nix/store/krp8r5pscihz6fqax7h8ixcig7cfaccy-python3.13-amd-quark-0.11.1-dist \
  /nix/store/7y5ng8pz652mybhn3i9pxgdip4rg8f37-python3.14-amd-quark-0.11.1-dist \
  /nix/store/2b8kpcp20vjxsm2974jz70hffs6s6wp2-python3.13-amd-quark-0.11.1 \
  /nix/store/8mn9km03xs3yr0v39bhm839baapvvbig-python3.13-onnxslim-0.1.95 \
  /nix/store/yd3qhaypjy93qz7x36nzijhp5ki3ybbr-python3.14-amd-quark-0.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.onnxslim
- python314Packages.onnxslim
- python313Packages.amd-quark
- python314Packages.amd-quark

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.onnxslim
- python314Packages.onnxslim
- python314Packages.amd-quark
- python313Packages.amd-quark

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.amd-quark
- python313Packages.onnxslim
- python314Packages.amd-quark
- python314Packages.onnxslim
