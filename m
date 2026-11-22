From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pym3u8downloader: 0.1.8 -> 0.1.9
Date: Sun, 22 Nov 2026 20:54:05 +0000
Message-ID: <591649.c7085632294@nixpkgs.nixlore.dev>
In-Reply-To: <591649@nixpkgs.nixlore.dev>
References: <591649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591649#issuecomment-7085632294
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591649`
Commit: [`5a631ffb1d557946b3ca96a86c60c44fd4fa20c4`](https://github.com/NixOS/nixpkgs/commit/5a631ffb1d557946b3ca96a86c60c44fd4fa20c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a631ffb1d557946b3ca96a86c60c44fd4fa20c4..pull/591649/head))
Merge: [`4f745d0078dfbdd515736fad350eb6eba0250550`](https://github.com/NixOS/nixpkgs/commit/4f745d0078dfbdd515736fad350eb6eba0250550)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45068586992/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7x4v1gsgc97f57lm2rsrkprfxjhcnrlw-python3.14-pym3u8downloader-0.1.9 \
  /nix/store/kackqjxgvai4ni6krl2rb9b3frmgjmhw-python3.14-pym3u8downloader-0.1.9-dist \
  /nix/store/i5q21g3rr9723c9qj8f8wvbb6vhs7z5p-python3.13-pym3u8downloader-0.1.9-dist \
  /nix/store/8q03fj80j42hf9bvw92dy4xqjwj9a3i7-python3.13-pym3u8downloader-0.1.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hrqal4r6f4kw2kfa4r6krhkc8sn65f70-python3.13-pym3u8downloader-0.1.9-dist \
  /nix/store/4x4k2rp6lb601dkpy0y5vam30v5n41jq-python3.14-pym3u8downloader-0.1.9 \
  /nix/store/p633q5ilqc8k6jbp0f5jbfz68i2qa3sh-python3.14-pym3u8downloader-0.1.9-dist \
  /nix/store/hrfh81550dcj684ix1pw2ghwx8m3zrni-python3.13-pym3u8downloader-0.1.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lxg1pa3nspvn6xv18jqrd4707h9hv2h6-python3.14-pym3u8downloader-0.1.9-dist \
  /nix/store/qrf77ypcwkq1hyalnwqv9y3aj8mgb8qi-python3.14-pym3u8downloader-0.1.9 \
  /nix/store/393p7s1wgjnkl3283917jbnfifvx09fp-python3.13-pym3u8downloader-0.1.9-dist \
  /nix/store/rlf90b333nkifc66xkijbz1s0jx73kx6-python3.13-pym3u8downloader-0.1.9
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pym3u8downloader
- python313Packages.pym3u8downloader

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pym3u8downloader
- python313Packages.pym3u8downloader

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pym3u8downloader
- python314Packages.pym3u8downloader
