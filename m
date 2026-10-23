From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pykcs11: 1.5.18 -> 1.5.21
Date: Fri, 23 Oct 2026 04:45:15 +0000
Message-ID: <557650.c6357589759@nixpkgs.nixlore.dev>
In-Reply-To: <557650@nixpkgs.nixlore.dev>
References: <557650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557650#issuecomment-6357589759
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557650`
Commit: [`bdb031710a50bf1f279461548c404db04b194211`](https://github.com/NixOS/nixpkgs/commit/bdb031710a50bf1f279461548c404db04b194211) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bdb031710a50bf1f279461548c404db04b194211..pull/557650/head))
Merge: [`22619ab0ac90e08e64d8e37bb3b26cbed2518a40`](https://github.com/NixOS/nixpkgs/commit/22619ab0ac90e08e64d8e37bb3b26cbed2518a40)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39901547823/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jnkx5cd7wr59ykd2if6bcynxf55lwmdn-python3.13-kagglehub-1.0.2-dist \
  /nix/store/qg1jj4r77s858xs9b7i528c2kzvfz9aw-python3.14-pykcs11-1.5.20 \
  /nix/store/whzzm9n9864l6x0mjh43w6ywpn3b1z70-python3.14-kagglehub-1.0.2 \
  /nix/store/yg5lmpyjn0k5zv18zs0pb3fcks0a9rx6-python3.13-pykcs11-1.5.20-dist \
  /nix/store/ld89qn2immpl1cdzgiw0zaqq3m2iy3zk-python3.14-pykcs11-1.5.20-testout \
  /nix/store/db6gfsgxvb0b5pp28608dxm6gwyiq9n0-python3.13-model-signing-1.1.1 \
  /nix/store/3ms9dkrv9pc32wmq1zkrlfwi9mfbk972-gnome-secrets-14.0 \
  /nix/store/zv66raryj0gqnywq1d9lgai8dqb2bx2s-python3.14-pykcs11-1.5.20-dist \
  /nix/store/n2kgnzxibzysf41zdcmiakrpqm44hyh5-python3.14-model-signing-1.1.1 \
  /nix/store/yz139g34v91lzgpxlb3iva535hjcczxp-python3.14-kagglehub-1.0.2-dist \
  /nix/store/3q8z3x1qqz9xz0d5k56qk13didz92qc1-python3.13-kagglehub-1.0.2 \
  /nix/store/5w6jqfx93a2fq57psizahxjxiyz6hnfa-python3.13-pykcs11-1.5.20-testout \
  /nix/store/sday317s9fq14j1s4bva180ibdkfnf66-python3.14-model-signing-1.1.1-dist \
  /nix/store/hgk0r63ni0vfwa7zvl82dq9yvim0a24d-python3.13-model-signing-1.1.1-dist \
  /nix/store/b84iaklqxk6xih4s6z3lcd9n0y72jq3l-python3.13-pykcs11-1.5.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rdilganzmd4838291dhsxkadawfdqn2b-python3.14-model-signing-1.1.1 \
  /nix/store/5a4rc5ha5wsb42jqf1jwcx5m27hs9y71-python3.14-pykcs11-1.5.20 \
  /nix/store/bwr1p4bkgg5444j6s8w5i8m9z4kgf5cc-python3.13-model-signing-1.1.1-dist \
  /nix/store/jif4yphr10yp2x2vx7l3w0j8g1kkvlm6-python3.14-pykcs11-1.5.20-testout \
  /nix/store/viyf9xx8z98fdxgsmmcihnnpcpms7rj7-python3.13-kagglehub-1.0.2-dist \
  /nix/store/vvggsnph1pdfvbjnmyx51pcwpjbm5nzh-gnome-secrets-14.0 \
  /nix/store/2xsvswpn0i3wsixp939zk1wjwixb4r7v-python3.13-pykcs11-1.5.20 \
  /nix/store/7xsl0mrxh7nbx6gpm5ppnwmb891sa256-python3.13-pykcs11-1.5.20-testout \
  /nix/store/v6jzx6xq8shv08c920h6b8zb0jdh9dal-python3.13-kagglehub-1.0.2 \
  /nix/store/0cafi7md96ps3mgva6j1g04l42585xv2-python3.13-model-signing-1.1.1 \
  /nix/store/4bmzyk8yw99nsd3njayxa5m9f99mrdij-python3.13-pykcs11-1.5.20-dist \
  /nix/store/a9xy2dqzrvwwmyaimsqr31fsbfzc9kq2-python3.14-pykcs11-1.5.20-dist \
  /nix/store/i28cp78xghcxvwnqza9smhfv8i163nys-python3.14-model-signing-1.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/grg8mprwmvdhqa11gwr5njgz9d4w7mdz-python3.13-kagglehub-1.0.2 \
  /nix/store/3dxdbp7jy2ysqnip6k8m6ibmwz1alivm-python3.13-model-signing-1.1.1 \
  /nix/store/bdhmm51bxcl5cp0xb305fyalcvy5kvqv-python3.14-model-signing-1.1.1 \
  /nix/store/5ykpnalqaxgrchjkwvd8kldj2pbzjh3a-python3.14-pykcs11-1.5.20 \
  /nix/store/j1i43bqk30cf51zfbah22xv5x5brglmb-python3.14-pykcs11-1.5.20-testout \
  /nix/store/pdjj7arsbls7sk5msbgwjmzpr8zijbdy-python3.14-pykcs11-1.5.20-dist \
  /nix/store/k9cbspqvh13l23zpjkirqd8im588yf5w-python3.13-pykcs11-1.5.20 \
  /nix/store/nmigc2hvjbqgpx1pibx9h32jdig4mfz6-python3.13-pykcs11-1.5.20-testout \
  /nix/store/5rp0w7hc7lz9p2fkc1zq0y5mlb9z218p-python3.13-pykcs11-1.5.20-dist \
  /nix/store/m7nmqjrgl4l8ihm4a1azxcxw8v7biqcp-python3.14-model-signing-1.1.1-dist \
  /nix/store/qsbf2syvs4y1aj5rclyp0k9i6ix4wsfw-python3.13-kagglehub-1.0.2-dist \
  /nix/store/m8b69mk0vrw9dwaay7bg9bb1yw98b3x2-python3.13-model-signing-1.1.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- gnome-secrets
- python313Packages.pykcs11
- python313Packages.model-signing
- python314Packages.model-signing
- python314Packages.pykcs11
- python314Packages.kagglehub
- python313Packages.kagglehub

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python314Packages.kagglehub

  :white_check_mark: 6 packages built:

- python313Packages.model-signing
- python313Packages.pykcs11
- python313Packages.kagglehub
- gnome-secrets
- python314Packages.pykcs11
- python314Packages.model-signing

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python314Packages.kagglehub

  :white_check_mark: 5 packages built:

- python313Packages.kagglehub
- python313Packages.model-signing
- python313Packages.pykcs11
- python314Packages.model-signing
- python314Packages.pykcs11
