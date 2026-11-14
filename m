From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 4.3.1 -> 4.3.2
Date: Sat, 14 Nov 2026 09:27:55 +0000
Message-ID: <587613.c6875208405@nixpkgs.nixlore.dev>
In-Reply-To: <587613@nixpkgs.nixlore.dev>
References: <587613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587613#issuecomment-6875208405
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587613`
Commit: [`929dc04d9773b7eb35f4a03751e8a0b1c95cf679`](https://github.com/NixOS/nixpkgs/commit/929dc04d9773b7eb35f4a03751e8a0b1c95cf679) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/929dc04d9773b7eb35f4a03751e8a0b1c95cf679..pull/587613/head))
Merge: [`4b97e63121885c29974821e30799bb3afc7747be`](https://github.com/NixOS/nixpkgs/commit/4b97e63121885c29974821e30799bb3afc7747be)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43578316486/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i7b7ingl7j7klz0al6dv4q0kvzxaiqms-airlift-0.4.0 \
  /nix/store/wlfc1bxz69lj9n4n0xygciyrx5ja5x8c-aptakube-1.22.1 \
  /nix/store/gb1ghwb4kdp1cj1m9afgfifxzh900q2l-kubernetes-helm-4.3.2 \
  /nix/store/g9kminwxrs7bvb4ssjgcc4gqbfxkg4y7-kube-diagrams-0.9.0 \
  /nix/store/4r9q7nhhfld9pd89i5b1qvfwr2mgi4rc-airlift-0.4.0-dist \
  /nix/store/iwyv6x287acg7f30kq2qnjs97mwf4rnr-chart-testing-3.15.0 \
  /nix/store/7j4qxjdki8vk1s6in1sn5vdnascv3kll-holos-0.106.0 \
  /nix/store/g7qil0gy203fxrvj9gqlxndq10vdnkjw-fluvio-cli-0.18.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3nn229l86xx2c086nlpjjm9y15p5arph-holos-0.106.0 \
  /nix/store/z8pjyxnd97yxnp5yqbvmvc729a5r5fvv-fluvio-cli-0.18.1 \
  /nix/store/wl52jdxcpd0a25c8a57n6789x6d1q03j-airlift-0.4.0-dist \
  /nix/store/f20ngdz8dypzkxnchapzby72487fzwsh-airlift-0.4.0 \
  /nix/store/d4v3ngyb0prb4n64i0ir7nn57l5mhhj3-kube-diagrams-0.9.0 \
  /nix/store/jsc4d154qyhhmbqzlk8fbdqrf42pwasn-kubernetes-helm-4.3.2 \
  /nix/store/jsyq22pm1lwyl5m437sdi0rsrcz8kydw-chart-testing-3.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/56fw28va36ysnk6yprra8kgf4cg94nk9-fluvio-cli-0.18.1 \
  /nix/store/hzzvbpw86333csbl3salip7cp9smby0d-airlift-0.4.0-dist \
  /nix/store/c74dfqgj318xmlxzcwz9b3fvdcc5c768-airlift-0.4.0 \
  /nix/store/gv3wn5a4bgkv7zwzh8mr0pqw57mrjab5-chart-testing-3.15.0 \
  /nix/store/63fnfpk8jap4rr120vfn1qqrhy8vbgy0-holos-0.106.0 \
  /nix/store/ds670ri2ny936bh0ikjnmwn3rl1lhb01-kubernetes-helm-4.3.2 \
  /nix/store/d5a7cdmb4rx1w52xbr31ffwrsl176vkc-kube-diagrams-0.9.0 \
  /nix/store/j458w888pdvi6441ksmar585g27l6217-aptakube-1.22.1
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- chart-testing
- fluvio
- holos
- kube-diagrams
- kubernetes-helm
- airlift
- aptakube

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- fluvio
- holos
- chart-testing
- kubernetes-helm
- airlift
- kube-diagrams

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- airlift
- aptakube
- chart-testing
- fluvio
- holos
- kube-diagrams
- kubernetes-helm
