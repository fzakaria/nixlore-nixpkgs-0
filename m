From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nitypes: 1.1.0 -> 1.1.0.dev3
Date: Thu, 22 Oct 2026 23:46:26 +0000
Message-ID: <561598.c6353838372@nixpkgs.nixlore.dev>
In-Reply-To: <561598@nixpkgs.nixlore.dev>
References: <561598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561598#issuecomment-6353838372
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561598`
Commit: [`648179c5ec9d8f42598a85f43e6002cc6b039334`](https://github.com/NixOS/nixpkgs/commit/648179c5ec9d8f42598a85f43e6002cc6b039334) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/648179c5ec9d8f42598a85f43e6002cc6b039334..pull/561598/head))
Merge: [`c7565e9139354e015a9f44fb1435d2477d423551`](https://github.com/NixOS/nixpkgs/commit/c7565e9139354e015a9f44fb1435d2477d423551)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39873508587/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/454n2s431m65rpshydvgq7vjcy6yydnk-python3.14-nitypes-1.1.0.dev3 \
  /nix/store/q6mnsv9l62zd7c65vycyljyphxkjx3l8-python3.14-nidaqmx-1.6.0-dist \
  /nix/store/x6kin8pa3fbpkvc5zq9jsqlyli11aqyk-python3.13-nidaqmx-1.6.0-dist \
  /nix/store/sq3vydzi2pd53dbnsxfbx127lry50sax-python3.13-nitypes-1.1.0.dev3 \
  /nix/store/rz1ffvikzfs40ch8wls31s85q5nq38r4-python3.14-nitypes-1.1.0.dev3-dist \
  /nix/store/7zmwsr83r3v2rkfifhx5kqxz4hc19ajd-python3.14-nidaqmx-1.6.0 \
  /nix/store/jc42dps71vzcbdnm5qk6jyawjjff7lw8-python3.13-nidaqmx-1.6.0 \
  /nix/store/9bis9ibjbwni2wsr27zazx0r7anam62d-python3.13-nitypes-1.1.0.dev3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lr8nj2dxclm9vpzykpxcxvx8yaqcgpzv-python3.13-nitypes-1.1.0.dev3 \
  /nix/store/78h5x6gpkxpn1phbkii04wnf70xnr897-python3.14-nidaqmx-1.6.0 \
  /nix/store/qnbs5x1x5ccsclwnspvfc47pzcvv6gwz-python3.14-nitypes-1.1.0.dev3 \
  /nix/store/1gc8b321wkycyb4yln37lxwqznxryyx2-python3.14-nitypes-1.1.0.dev3-dist \
  /nix/store/x3pfd7c61h3j9ga046jhasv4ikbzss66-python3.13-nidaqmx-1.6.0 \
  /nix/store/ljzr6pxvxv8pj3p8i39qn1a9qikfwkwh-python3.13-nitypes-1.1.0.dev3-dist \
  /nix/store/9v1z7qyxwabvbf700ybii01b5r9lmdm5-python3.14-nidaqmx-1.6.0-dist \
  /nix/store/9hvljv9y03fadxcpjq72hajn1pg5skhw-python3.13-nidaqmx-1.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ww7jy86wr83jij00r32l76z8vsvxjlzs-python3.13-nidaqmx-1.6.0 \
  /nix/store/4rkbw3irf0bgszd5cmr35i88m0mgfb9h-python3.14-nidaqmx-1.6.0-dist \
  /nix/store/cpcmdyk8y21bbvp4h8dqi9ji4l9jrvdk-python3.14-nitypes-1.1.0.dev3-dist \
  /nix/store/bq0v6l3w5a1lixb42zifyi8bggaadqy1-python3.14-nidaqmx-1.6.0 \
  /nix/store/kyk15q2rwamyjf6yzgm2238rpqxzapki-python3.14-nitypes-1.1.0.dev3 \
  /nix/store/fsqaivfka557hvmvh3va0sbm681xm472-python3.13-nitypes-1.1.0.dev3 \
  /nix/store/26mwh3w5z7sd2s8zgpf3az9c3nh56087-python3.13-nidaqmx-1.6.0-dist \
  /nix/store/hg20y9fw2i34az3jflv8650ixrm87vky-python3.13-nitypes-1.1.0.dev3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.nidaqmx
- python314Packages.nitypes
- python313Packages.nitypes
- python313Packages.nidaqmx

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.nitypes
- python313Packages.nidaqmx
- python314Packages.nidaqmx
- python314Packages.nitypes

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.nidaqmx
- python313Packages.nitypes
- python314Packages.nidaqmx
- python314Packages.nitypes
