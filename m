From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calico-cni-plugin: 3.32.3 -> 3.32.4
Date: Mon, 16 Nov 2026 21:16:39 +0000
Message-ID: <589159.c6929612093@nixpkgs.nixlore.dev>
In-Reply-To: <589159@nixpkgs.nixlore.dev>
References: <589159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589159#issuecomment-6929612093
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589159`
Commit: [`1b2d152346df290ee04ea61651847fbab433a938`](https://github.com/NixOS/nixpkgs/commit/1b2d152346df290ee04ea61651847fbab433a938) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b2d152346df290ee04ea61651847fbab433a938..pull/589159/head))
Merge: [`884a52b87bfe0b49d58e74e09e46608c7691b118`](https://github.com/NixOS/nixpkgs/commit/884a52b87bfe0b49d58e74e09e46608c7691b118)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43954693330/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a981h72241vg2hsxsfkjfapjx88flwjh-calico-typha-3.32.4 \
  /nix/store/z62mx8j9zbrgpvcar38mb9hdnzbqrwib-confd-calico-3.32.4 \
  /nix/store/gic0737n6l6i8ysfzpndvqxwbvdiybkn-calico-pod2daemon-3.32.4 \
  /nix/store/3lf4zsj4mzfqjnvblp0fn7yfpp8v8wdy-calico-apiserver-3.32.4 \
  /nix/store/crmnwzzxsv8nj0sx2n34w38005h0kba0-calicoctl-3.32.4 \
  /nix/store/im40p38rn3717kzfzfl99jvn5pms67qy-calico-kube-controllers-3.32.4 \
  /nix/store/l4h53zas2r0hmj9vl0lr8ymwk4h6mcjl-calico-app-policy-3.32.4 \
  /nix/store/f6jp902xwxijj894mlccjma92y90g6xb-calico-cni-plugin-3.32.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qswb9n5cnxcfylk7lm4klawmpizwzg34-calico-kube-controllers-3.32.4 \
  /nix/store/fnlxg66djlac09przb5iq02wzih24f2b-calicoctl-3.32.4 \
  /nix/store/kw2jpay91p5gv8cjncrdc0glkcbawffy-calico-app-policy-3.32.4 \
  /nix/store/r7666jnghqj06n9zd0m4s9f14cxamnyr-calico-typha-3.32.4 \
  /nix/store/xgndfvvmx6l75941rz66jfgq3wmdfl97-calico-apiserver-3.32.4 \
  /nix/store/23j0mcl6bzxh7wh25xndrx8f8s4r359f-calico-pod2daemon-3.32.4 \
  /nix/store/gzpmp68ahn6kmrf7051hqmbvnkzzr229-confd-calico-3.32.4 \
  /nix/store/09jpklnsm1h36jbvqphb02flihicsbvd-calico-cni-plugin-3.32.4
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- calico-apiserver
- calico-kube-controllers
- calico-pod2daemon
- calico-typha
- calicoctl
- confd-calico
- calico-app-policy
- calico-cni-plugin

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- calico-app-policy
- calico-kube-controllers
- calico-pod2daemon
- calico-typha
- calicoctl
- confd-calico
- calico-cni-plugin
- calico-apiserver
