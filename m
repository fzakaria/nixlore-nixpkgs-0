From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calico-apiserver: 3.32.4 -> 3.33.1
Date: Fri, 06 Nov 2026 01:39:47 +0000
Message-ID: <583254.c6674500509@nixpkgs.nixlore.dev>
In-Reply-To: <583254@nixpkgs.nixlore.dev>
References: <583254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583254#issuecomment-6674500509
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583254`
Commit: [`f66a4c635c6b77c61a585ea21b47a8be9079c027`](https://github.com/NixOS/nixpkgs/commit/f66a4c635c6b77c61a585ea21b47a8be9079c027) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f66a4c635c6b77c61a585ea21b47a8be9079c027..pull/583254/head))
Merge: [`3d2ec15da2a17dab3e53e5452e369e2bf6104be3`](https://github.com/NixOS/nixpkgs/commit/3d2ec15da2a17dab3e53e5452e369e2bf6104be3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42143266027/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/28xfhsa0iyzwdjfbvfa7jav4gc399qxy-calico-typha-3.32.3 \
  /nix/store/fyw2axppjx58ny2vv4h6c67kwk4aqy6z-confd-calico-3.32.3 \
  /nix/store/mbhf5qd6zri6r13rmlinwac9z3x04dqp-calico-pod2daemon-3.32.3 \
  /nix/store/04gw3rndx6hpbmg4rv3r7i7nkrh4qkam-calico-apiserver-3.32.3 \
  /nix/store/h3a8xql3gi4spjl8acnlvxridqcsj3z1-calicoctl-3.32.3 \
  /nix/store/lgfasm82f5d3yh0rap9jziaway6pa0nm-calico-kube-controllers-3.32.3 \
  /nix/store/84y4h1528lwc0if1jp42zb92j70kabza-calico-app-policy-3.32.3 \
  /nix/store/5gchk88i49h81qlnnklv9v2y7i2hicfg-calico-cni-plugin-3.32.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ivzhv0709k3m3nf5j5k29c9v82hnivxr-confd-calico-3.32.3 \
  /nix/store/kk5j7fsiglab219hpx4yv0634y1w1wmy-calico-kube-controllers-3.32.3 \
  /nix/store/5ad9w94ilcyb2df4vccv08sallw099pn-calico-apiserver-3.32.3 \
  /nix/store/g1245kz2w4dayq3s827xbqwk22ap40jp-calico-app-policy-3.32.3 \
  /nix/store/lli1fbgy5nfh2d54a7yjcgbc7kfhr9k1-calico-pod2daemon-3.32.3 \
  /nix/store/y21pv2f410w29sy2b0jq9318pnb43cnl-calico-typha-3.32.3 \
  /nix/store/3rwmllqipb70c8n3ffjh14ii8qfd4b4r-calicoctl-3.32.3 \
  /nix/store/qv3djlzkwnxi82szzlkf5n2jlsxq1b03-calico-cni-plugin-3.32.3
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- calico-app-policy
- calico-kube-controllers
- calico-pod2daemon
- calico-typha
- calicoctl
- confd-calico
- calico-cni-plugin
- calico-apiserver

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- calico-apiserver
- calico-kube-controllers
- calico-pod2daemon
- calico-typha
- calicoctl
- confd-calico
- calico-cni-plugin
- calico-app-policy
