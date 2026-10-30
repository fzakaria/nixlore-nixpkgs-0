From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.anonymizer: 3.2.3 -> 3.3.2
Date: Fri, 30 Oct 2026 05:50:05 +0000
Message-ID: <580282.c6515998159@nixpkgs.nixlore.dev>
In-Reply-To: <580282@nixpkgs.nixlore.dev>
References: <580282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580282#issuecomment-6515998159
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580282`
Commit: [`a5a80a8418dc0294c107409b81f4257b1074a333`](https://github.com/NixOS/nixpkgs/commit/a5a80a8418dc0294c107409b81f4257b1074a333) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5a80a8418dc0294c107409b81f4257b1074a333..pull/580282/head))
Merge: [`34392e4c0058a48f865ea81ebb9f18ce139df20b`](https://github.com/NixOS/nixpkgs/commit/34392e4c0058a48f865ea81ebb9f18ce139df20b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41008468619/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m7ccwnkmhnn6b92gi1a2ga8q6y8qkr94-postgresql_anonymizer-3.3.2 \
  /nix/store/klc66327jp9qds0a02dkkc36kll2yxsd-postgresql_anonymizer-3.3.2 \
  /nix/store/mzrbzbf9jx3m788gvh5imjsamkdfv5ga-postgresql_anonymizer-3.3.2 \
  /nix/store/32cjs0swmkc89f98lckhkp6sxrn113sw-postgresql_anonymizer-3.3.2 \
  /nix/store/1p7y9jn2yn4apvj2xj8j9wnq3n8ml6nh-postgresql_anonymizer-3.3.2 \
  /nix/store/0ksxkav98zwqzk3psq5v9l3vpckyylgi-postgresql_anonymizer-3.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/clsf3hqahp14prqxyziawwml37m0gx1j-postgresql_anonymizer-3.3.2 \
  /nix/store/9xd4nl9yjzi03dbpn5l091ag9vypv1li-postgresql_anonymizer-3.3.2 \
  /nix/store/ria8mwsm8bfrcbnijpzdqbjf07aw1l2x-postgresql_anonymizer-3.3.2 \
  /nix/store/gyav8z9dw27wlqgvh5i1cwdcns6fydbw-postgresql_anonymizer-3.3.2 \
  /nix/store/47sbkyk3rfj98f8py3fvywvsmkxa42ld-postgresql_anonymizer-3.3.2 \
  /nix/store/y5zdajz47xfnlq7jdwhkcyh812qn2ayj-postgresql_anonymizer-3.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- postgresql14Packages.anonymizer
- postgresql15Packages.anonymizer
- postgresqlPackages.anonymizer (postgresql18Packages.anonymizer)
- postgresql16Packages.anonymizer
- postgresql17Packages.anonymizer
- postgresql19Packages.anonymizer

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- postgresql16Packages.anonymizer
- postgresql14Packages.anonymizer
- postgresqlPackages.anonymizer (postgresql18Packages.anonymizer)
- postgresql19Packages.anonymizer
- postgresql15Packages.anonymizer
- postgresql17Packages.anonymizer
