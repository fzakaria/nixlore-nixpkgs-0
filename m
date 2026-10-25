From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.conda: 26.5.2 -> 26.7.2
Date: Sun, 25 Oct 2026 13:57:16 +0000
Message-ID: <533842.c6398542872@nixpkgs.nixlore.dev>
In-Reply-To: <533842@nixpkgs.nixlore.dev>
References: <533842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533842#issuecomment-6398542872
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 533842`
Commit: [`be8fc6a78dc0873598131c2bf5efbf5206fb813f`](https://github.com/NixOS/nixpkgs/commit/be8fc6a78dc0873598131c2bf5efbf5206fb813f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be8fc6a78dc0873598131c2bf5efbf5206fb813f..pull/533842/head))
Merge: [`e8d2f9718cc63075156dccf55b09e5801a545e32`](https://github.com/NixOS/nixpkgs/commit/e8d2f9718cc63075156dccf55b09e5801a545e32)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40199700645/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bskm8qkyzsdr1q6pckhmdc9g9si6lrdp-python3.14-conda-26.7.2 \
  /nix/store/745rw8h9xbbi88d09b1y7bhg19jjhs8a-python3.13-conda-26.7.2 \
  /nix/store/f9jv0jixx65ym5cppy7288rczx0vicw0-python3.14-conda-26.7.2-dist \
  /nix/store/2sk8c0l0bkck29y499mbsjd6srs1lrsm-python3.13-conda-26.7.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xdyw5pni1xx8hk0pwm7j0kh96n6b9axv-python3.13-conda-26.7.2 \
  /nix/store/3wc5qylma3md5b7812zz7akjci2lx4zi-python3.13-conda-26.7.2-dist \
  /nix/store/95irindlfiqmn9wfn03090cimiawsvr2-python3.14-conda-26.7.2-dist \
  /nix/store/v0hv5hi2fr4b3b79f7hz2nx8sw2zaazy-python3.14-conda-26.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6b2smh4gi78ljqxrqvh43685ccrpl1ib-python3.13-conda-26.7.2-dist \
  /nix/store/qkyp0m3q280vg0j0lljrbm13aic4vsnc-python3.14-conda-26.7.2 \
  /nix/store/hhz6fwbsqq99hpx1jxkddyx6z1k5kkkg-python3.14-conda-26.7.2-dist \
  /nix/store/vssas8rggir7p055df11wgjh14j78qwk-python3.13-conda-26.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.conda
- python314Packages.conda

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.conda
- python314Packages.conda

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.conda
- python314Packages.conda
