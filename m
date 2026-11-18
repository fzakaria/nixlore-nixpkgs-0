From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-unwrapped: 1.164.2 -> 1.165.0
Date: Wed, 18 Nov 2026 18:23:58 +0000
Message-ID: <589972.c6987638595@nixpkgs.nixlore.dev>
In-Reply-To: <589972@nixpkgs.nixlore.dev>
References: <589972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589972#issuecomment-6987638595
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589972`
Commit: [`bd911dfdb930ed7b44916606e60bf6754a14883c`](https://github.com/NixOS/nixpkgs/commit/bd911dfdb930ed7b44916606e60bf6754a14883c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd911dfdb930ed7b44916606e60bf6754a14883c..pull/589972/head))
Merge: [`62f8429c7d35b1772b438704196f256c7f0120a4`](https://github.com/NixOS/nixpkgs/commit/62f8429c7d35b1772b438704196f256c7f0120a4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44367522278/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n3qayz183dzhi21jczf9y0gw7k1qpjg6-python3.14-synapse-http-antispam-0.5.1 \
  /nix/store/29jnadr0qkcp8jgp6jir74zv16jnshag-python3.14-matrix-synapse-shared-secret-auth-2.0.3 \
  /nix/store/fxy81zz28pllxr9ixvapc94rwbl772fl-matrix-synapse-1.165.0 \
  /nix/store/wn24klc10j122nilbi9hwsyli2gkq8h5-python3.14-synapse-http-antispam-0.5.1-dist \
  /nix/store/mbb25iprqjafg7kpzmp2njn1d8dfy38z-python3.14-matrix-synapse-mjolnir-antispam-2.0.2-dist \
  /nix/store/nwazp27kaz3krsrkx1fjgl2nx5yjjbhz-python3.14-matrix-synapse-mjolnir-antispam-2.0.2 \
  /nix/store/qs0bszvqhakg6dsgz3msnv2dzzlpfvjl-python3.14-matrix-synapse-shared-secret-auth-2.0.3-dist \
  /nix/store/5iihw5i4zz364fanrdy0yacgrjz17wc7-python3.14-matrix-synapse-ldap3-0.4.0 \
  /nix/store/h4ywkkzrcfhwd9qall19l04qg4zfwv9v-python3.14-matrix-synapse-s3-storage-provider-1.7.0-dist \
  /nix/store/v6jnpj20smfdqd31gz9m2bb2f9q0kkzk-python3.14-matrix-synapse-s3-storage-provider-1.7.0 \
  /nix/store/xbi7j65ys0ws62s91261yiakr9n9hkab-python3.14-matrix-synapse-ldap3-0.4.0-dist \
  /nix/store/8i4faqfr65y423ym85g5hvz4i87bv8rv-matrix-synapse-1.165.0-dist \
  /nix/store/jmp5l9bh3x7f18bq4646jibfih1pr4lv-matrix-synapse-1.165.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zgb9js46dwghllfhay4vl15sm4qwv4mb-python3.14-synapse-http-antispam-0.5.1 \
  /nix/store/qikq5bldj4khxm9fn66z6rzbzsajr93q-python3.14-matrix-synapse-shared-secret-auth-2.0.3 \
  /nix/store/qg1fzi7nkj47d3rbmws6c81ba72bpaik-matrix-synapse-1.165.0 \
  /nix/store/pfm2jw8mc49z9lms46svskdv634jvcnv-python3.14-matrix-synapse-ldap3-0.4.0-dist \
  /nix/store/8wpqb275fyclspppjic48qd0zrn6hbp3-python3.14-matrix-synapse-ldap3-0.4.0 \
  /nix/store/7vxwhn015wysc95vmlyccslnk6k2am9y-python3.14-matrix-synapse-s3-storage-provider-1.7.0 \
  /nix/store/j5krjkqlk54qmnm41jzjw4yswiddz1ls-python3.14-matrix-synapse-mjolnir-antispam-2.0.2 \
  /nix/store/p4jb9a8qswxyy06wj68s9ga6h9kqwjpn-python3.14-synapse-http-antispam-0.5.1-dist \
  /nix/store/1k7a1anw8ww52fny1c8a5jpkddrpa3p0-python3.14-matrix-synapse-s3-storage-provider-1.7.0-dist \
  /nix/store/x3vbb4l9n0gyx3kb0q55idv694ggiyx2-python3.14-matrix-synapse-mjolnir-antispam-2.0.2-dist \
  /nix/store/v6l4c04yxsq1dba4qzyhx7i83npay5g1-python3.14-matrix-synapse-shared-secret-auth-2.0.3-dist \
  /nix/store/3m2d79inp7inl494a334s9yif00bnw91-matrix-synapse-1.165.0-dist \
  /nix/store/rnw9x70b9ycy4j227smf8cfvzjpmc28h-matrix-synapse-1.165.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 7 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-unwrapped
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-ldap3

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 7 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-unwrapped
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-ldap3
