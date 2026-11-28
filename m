From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calico-cni-plugin: 3.32.4 -> 3.33.1
Date: Sat, 28 Nov 2026 12:37:44 +0000
Message-ID: <594533.c7239358351@nixpkgs.nixlore.dev>
In-Reply-To: <594533@nixpkgs.nixlore.dev>
References: <594533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594533#issuecomment-7239358351
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594533`
Commit: [`2517888cbf55e4c50b64c7ba079e94e58eef92a9`](https://github.com/NixOS/nixpkgs/commit/2517888cbf55e4c50b64c7ba079e94e58eef92a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2517888cbf55e4c50b64c7ba079e94e58eef92a9..pull/594533/head))
Merge: [`f8396d28c253696baf020dc5b29ed4272fd234e0`](https://github.com/NixOS/nixpkgs/commit/f8396d28c253696baf020dc5b29ed4272fd234e0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46143516646/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4phh4nhmng9dxc3sn4ckdwwn47sv8kvy-calico-typha-3.33.1 \
  /nix/store/46214m6s4krv05m5licivpryl3wzjn0m-calico-cni-plugin-3.33.1 \
  /nix/store/6ih57xan6qfpmzsjifpk52118k103fg3-calico-app-policy-3.33.1 \
  /nix/store/c77d2aw8pakicm7i7nbyw3a8y65b1hms-calico-apiserver-3.33.1 \
  /nix/store/1h59j2wrab167lwgm3bzj4rg0gqlaf1l-calicoctl-3.33.1 \
  /nix/store/l0rkc7xazd5q4xwqwbznlrpxrdrw2g6r-calico-kube-controllers-3.33.1 \
  /nix/store/q38ma4h433msby35x0kasgjfv1iaf3yf-calico-pod2daemon-3.33.1 \
  /nix/store/8f21k315ld0fx5i7kc7zh7xnc9n20byx-confd-calico-3.33.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6fq3ryi786r2mnx4yv10qplk9am940xz-confd-calico-3.33.1 \
  /nix/store/ral5cw28vgap8ghx2v4i42aikngg9mrq-calico-typha-3.33.1 \
  /nix/store/s9aqpnjm6ahd7pdb3adxsxb6fikspkas-calico-cni-plugin-3.33.1 \
  /nix/store/j42jk7gjl3b6ibyilrf3ql06g22bqkiv-calico-kube-controllers-3.33.1 \
  /nix/store/pg9wg0rk4s8r1947kklc2j6b3jgrnhiz-calico-app-policy-3.33.1 \
  /nix/store/caabb1g0rc3v9djpcvyfpdm0mpbddal8-calico-pod2daemon-3.33.1 \
  /nix/store/yyl29fy6n4q1k94cyxqaq0lahqjy127z-calico-apiserver-3.33.1 \
  /nix/store/xx7xglwa65n6k1hqk8nv0cz5vy36njf4-calicoctl-3.33.1
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- calico-cni-plugin
- calico-kube-controllers
- calico-pod2daemon
- calico-typha
- calicoctl
- confd-calico
- calico-app-policy
- calico-apiserver

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- calico-app-policy
- calico-apiserver
- calico-pod2daemon
- calico-typha
- calicoctl
- confd-calico
- calico-cni-plugin
- calico-kube-controllers
