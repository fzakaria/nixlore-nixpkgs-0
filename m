From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calico-kube-controllers: 3.32.4 -> 3.33.1
Date: Fri, 23 Oct 2026 04:13:40 +0000
Message-ID: <558182.c6357208444@nixpkgs.nixlore.dev>
In-Reply-To: <558182@nixpkgs.nixlore.dev>
References: <558182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558182#issuecomment-6357208444
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558182`
Commit: [`3c884ca3c50d5ca920f05844a5d7afa95dbb0d4f`](https://github.com/NixOS/nixpkgs/commit/3c884ca3c50d5ca920f05844a5d7afa95dbb0d4f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c884ca3c50d5ca920f05844a5d7afa95dbb0d4f..pull/558182/head))
Merge: [`2a0d2c4308b1004f756a490f9437e89f916cf357`](https://github.com/NixOS/nixpkgs/commit/2a0d2c4308b1004f756a490f9437e89f916cf357)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39897054393/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x0w7wic7q3y13gl2dizradzlmw5mz6fv-calico-app-policy-3.32.2 \
  /nix/store/lyiv31j2si42pkvjp5hmi2jbc7pbkcqz-calicoctl-3.32.2 \
  /nix/store/r3v8k6lzc0qklsalc1iyv8rqz9mjp55n-calico-kube-controllers-3.32.2 \
  /nix/store/yq2gp3gp6rmi98vg9y7sq3fkn3rjyxp6-calico-apiserver-3.32.2 \
  /nix/store/zpxsi7vm2f66c40vkzn8cd5ypb0b37kj-calico-cni-plugin-3.32.2 \
  /nix/store/zd2f5wvnwypj9lif5k801li3dgzy31jy-calico-pod2daemon-3.32.2 \
  /nix/store/fiflpj12py1ibjzkvzman04bzhpxj2qx-confd-calico-3.32.2 \
  /nix/store/8af55g38drzv79yxqx2qasi2s5bwg5c4-calico-typha-3.32.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bkkcpl8aqggd57gczl1krydqg1zyzpll-calico-cni-plugin-3.32.2 \
  /nix/store/qjr3bhpdlrhn34ykk0iksp2xzqxf8lav-calico-typha-3.32.2 \
  /nix/store/z4ssyc74km9zlz78afk4b1dpcmbk300m-calico-pod2daemon-3.32.2 \
  /nix/store/05fircjvbzh7pd90mnc12qcq1apg2nii-calico-apiserver-3.32.2 \
  /nix/store/l646dg8cqxqbb9l028k6p8af7ysnmw4c-calico-app-policy-3.32.2 \
  /nix/store/r2wrdksmypydkisfiii0cf4ih2sr6ig9-calicoctl-3.32.2 \
  /nix/store/piqrsc5dcffibvxz8q0jlwq8763zlpdd-confd-calico-3.32.2 \
  /nix/store/6pr7wc0wllwqqvh079ac7xfkd8l9hz39-calico-kube-controllers-3.32.2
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
- calico-cni-plugin
- calico-app-policy

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- calico-apiserver
- calico-kube-controllers
- calico-pod2daemon
- calico-typha
- calicoctl
- calico-cni-plugin
- calico-app-policy
- confd-calico

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
