From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpsoauth: 2.0.0 -> 3.0.1
Date: Sat, 07 Nov 2026 09:13:21 +0000
Message-ID: <583881.c6704921186@nixpkgs.nixlore.dev>
In-Reply-To: <583881@nixpkgs.nixlore.dev>
References: <583881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583881#issuecomment-6704921186
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583881`
Commit: [`778f6f5d5a29100ad8adc0ce1a4f403e5aa21ee7`](https://github.com/NixOS/nixpkgs/commit/778f6f5d5a29100ad8adc0ce1a4f403e5aa21ee7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/778f6f5d5a29100ad8adc0ce1a4f403e5aa21ee7..pull/583881/head))
Merge: [`9d746738bc0e4b8f3f3a0b553ccb70000c2bb695`](https://github.com/NixOS/nixpkgs/commit/9d746738bc0e4b8f3f3a0b553ccb70000c2bb695)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42358010337/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bpwg1p9p3bgprm7anzqpljsawm56b2pr-python3.13-glocaltokens-0.7.6-dist \
  /nix/store/2awi314h5is7mj17sdvbpnfcp3b2pyxb-python3.13-gpsoauth-3.0.0 \
  /nix/store/n8m6jl2fy4cdxswqhx0q7nd6xrjvp0yl-python3.13-glocaltokens-0.7.6 \
  /nix/store/xbzacfhdr026w0l1vjl1rq0pky86j143-python3.14-glocaltokens-0.7.6 \
  /nix/store/5pflpv5kai65nafn11vf5k2q68a7lrl1-python3.13-gpsoauth-3.0.0-dist \
  /nix/store/i8hqhi8b93dnhb9pacjqnxjk7jsqj3sg-python3.14-gpsoauth-3.0.0-dist \
  /nix/store/z2km0hz25h8fl4mypbwxagppqgpncf3s-python3.14-gpsoauth-3.0.0 \
  /nix/store/0f8x97vz39kirc0qyxpz8ifyqyj5nilh-python3.14-glocaltokens-0.7.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vw6rj6fkz1vbv9s0brgfs2nm5mbjybjl-python3.14-glocaltokens-0.7.6-dist \
  /nix/store/i0n0f3lb575306rh11z1vrkiw076r6lk-python3.13-gpsoauth-3.0.0 \
  /nix/store/sxp58fns8n2m9wg6aksgfnv451xc35da-python3.13-glocaltokens-0.7.6-dist \
  /nix/store/ph7ihwaas8fgv21n9vwrkzcpz0m7lmsy-python3.13-gpsoauth-3.0.0-dist \
  /nix/store/6gi8yx5bmh3hc8m3jg8989pdnhhhan60-python3.14-gpsoauth-3.0.0-dist \
  /nix/store/38zs6fn8n92677ppsr82np8qdvl6jqym-python3.14-gpsoauth-3.0.0 \
  /nix/store/9inab79l8gvil4zpbdsyrzzrwfil5w4h-python3.13-glocaltokens-0.7.6 \
  /nix/store/k495464hf6kdjgmhvid0xip2achssn9m-python3.14-glocaltokens-0.7.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vim198zdh41q8wdf639grklzgymd8pbz-python3.13-glocaltokens-0.7.6 \
  /nix/store/8ymm2ijdc8rp1h1plyvfbqxz1lac4hyj-python3.13-glocaltokens-0.7.6-dist \
  /nix/store/415d16gnbgyr6nmwd5pzfcilb13q44jf-python3.14-glocaltokens-0.7.6-dist \
  /nix/store/m7h68xghw2iwv9frq3365f57ybicsnmn-python3.14-gpsoauth-3.0.0 \
  /nix/store/xyqn2ykk8xcmc0ax2qhj9bmgfgv48p9s-python3.14-gpsoauth-3.0.0-dist \
  /nix/store/h3ba021yrp8356fvzvsk7m7ffhjqvvbr-python3.13-gpsoauth-3.0.0-dist \
  /nix/store/qdpmvk70s5mxc0hk0avvfqkax5kzg2dv-python3.14-glocaltokens-0.7.6 \
  /nix/store/4xkyflv07bzpjsh183rd5malz6pm4haj-python3.13-gpsoauth-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.gpsoauth
- python314Packages.gpsoauth
- python314Packages.glocaltokens
- python313Packages.glocaltokens

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.gpsoauth
- python314Packages.gpsoauth
- python314Packages.glocaltokens
- python313Packages.glocaltokens

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.glocaltokens
- python313Packages.gpsoauth
- python314Packages.glocaltokens
- python314Packages.gpsoauth
