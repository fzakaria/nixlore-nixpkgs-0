From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.citeproc-py: 0.11.0 -> 0.11.1
Date: Sun, 25 Oct 2026 01:18:57 +0000
Message-ID: <576332.c6391858901@nixpkgs.nixlore.dev>
In-Reply-To: <576332@nixpkgs.nixlore.dev>
References: <576332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576332#issuecomment-6391858901
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576332`
Commit: [`50d3f970b34613f3d806c3539b68c60aad321a76`](https://github.com/NixOS/nixpkgs/commit/50d3f970b34613f3d806c3539b68c60aad321a76) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50d3f970b34613f3d806c3539b68c60aad321a76..pull/576332/head))
Merge: [`a7f7b50ef8ebc5166dd505c115f9f389c86c8a99`](https://github.com/NixOS/nixpkgs/commit/a7f7b50ef8ebc5166dd505c115f9f389c86c8a99)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40149309361/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lyh22jignazq0hhyp32zyx8lp598bria-python3.13-citeproc-py-0.11.1-dist \
  /nix/store/l4acd795r986hdljdzxqj727arags6ym-python3.14-citeproc-py-0.11.1-dist \
  /nix/store/y5qxazmisp3nayxanl3varjqnxixfsp7-python3.13-citeproc-py-0.11.1 \
  /nix/store/b48xvijmzjm7xni3r9gf67cs4sgs75r2-python3.14-citeproc-py-0.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d80llszrhyihihq0xnsmq4iqvi04ksgs-python3.13-citeproc-py-0.11.1-dist \
  /nix/store/zar31y6pa1ylsy6c920ximszp610js2j-python3.13-citeproc-py-0.11.1 \
  /nix/store/ngkylbgx72y1ksj19mvb6sxd7lqqk161-python3.14-citeproc-py-0.11.1 \
  /nix/store/jic03hn7x86dkgk5p8ijr8dqdii14zzg-python3.14-citeproc-py-0.11.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cscmrh47ani3ybivw71dk0ymqzdza19j-python3.13-citeproc-py-0.11.1-dist \
  /nix/store/qvbi23ikkk97nbdh7f18hq4g9bjf16m5-python3.14-citeproc-py-0.11.1-dist \
  /nix/store/q1f0k6w1z2jpd8zy5qp20gm249b1ljys-python3.13-citeproc-py-0.11.1 \
  /nix/store/g7hddsvkk40d2w4hdmkg4c152jk6kmzp-python3.14-citeproc-py-0.11.1
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.duecredit
- python314Packages.duecredit

  :white_check_mark: 2 packages built:

- python314Packages.citeproc-py
- python313Packages.citeproc-py

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.duecredit
- python313Packages.duecredit

  :white_check_mark: 2 packages built:

- python314Packages.citeproc-py
- python313Packages.citeproc-py

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.duecredit
- python314Packages.duecredit

  :white_check_mark: 2 packages built:

- python313Packages.citeproc-py
- python314Packages.citeproc-py
