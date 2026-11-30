From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-paramiko: 5.1.0.20261030 -> 5.1.0.20261125
Date: Mon, 30 Nov 2026 21:55:39 +0000
Message-ID: <595657.c7293100075@nixpkgs.nixlore.dev>
In-Reply-To: <595657@nixpkgs.nixlore.dev>
References: <595657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595657#issuecomment-7293100075
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595657`
Commit: [`b88205bb326352353e3ffbd70949c535039de721`](https://github.com/NixOS/nixpkgs/commit/b88205bb326352353e3ffbd70949c535039de721) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b88205bb326352353e3ffbd70949c535039de721..pull/595657/head))
Merge: [`227ca26049a27f211d4cd8f8dc8e980a27ad9ad0`](https://github.com/NixOS/nixpkgs/commit/227ca26049a27f211d4cd8f8dc8e980a27ad9ad0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46507992896/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s3f6774sgypj5gh7n9f6v2cv2k430wzi-python3.13-pyinfra-3.9.2 \
  /nix/store/dqdybm0z685cwg69yzl08c21hsa2svv4-python3.14-types-paramiko-5.1.0.20261125 \
  /nix/store/607dwqksdrd7hk4z5k8pbvjg4w14wfsg-python3.14-pyinfra-3.9.2-dist \
  /nix/store/znjr8zc5kyva1hmqpiivwv4a848a4qda-python3.14-types-paramiko-5.1.0.20261125-dist \
  /nix/store/kjlra9xq3k5mjm2cx310adn72d76dw8i-python3.13-pyinfra-3.9.2-dist \
  /nix/store/kkasdxfsaqqwiiavlr80sdjrhmma2dg9-python3.13-types-paramiko-5.1.0.20261125 \
  /nix/store/2ci0hfdz22d6zzxjy63sg66kn9s4xd5r-skypilot-0.12.0-dist \
  /nix/store/6vndak7v899d6nbvvgnxzi94hm84vxb7-skypilot-0.12.0 \
  /nix/store/4xm8a4x2s04l31r5pji4d6hs3qc5m7fv-python3.14-pyinfra-3.9.2 \
  /nix/store/zy614hmyqg0h8nhk7i42441w9skfnx3a-python3.13-types-paramiko-5.1.0.20261125-dist \
  /nix/store/nc15l911hx085wkgfxkw2yq3avg5gz6i-python3.14-pyinfra-3.9.2 \
  /nix/store/p7pqhfkcs8n90q7ihw98zv7q55bw3wmi-python3.14-pyinfra-3.9.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r6yi8q4r1hc4fww7v63j6p12b37ms5ny-skypilot-0.12.0 \
  /nix/store/60rb27hwynvwp49xch4fqqqcg4902hzi-python3.14-types-paramiko-5.1.0.20261125 \
  /nix/store/kxvp2l9ps5jwvwf3n8rf0zz7ii86pk4i-skypilot-0.12.0-dist \
  /nix/store/c0sdx4jg9fi0ni0i5nlsc1wxb6ma5b32-python3.14-types-paramiko-5.1.0.20261125-dist \
  /nix/store/2db4innhwgyl9nykgmk1n85z9vsbakwi-python3.13-types-paramiko-5.1.0.20261125 \
  /nix/store/h90xqsgyi053ihf66f6awzb9nsnvz5a6-python3.14-pyinfra-3.9.2 \
  /nix/store/46wzrd9kpfmsmaypg9zm1wbayvhz4s5s-python3.14-pyinfra-3.9.2-dist \
  /nix/store/m4c3jzb3m085ab4wjjy2v48bp4wb0fv7-python3.13-types-paramiko-5.1.0.20261125-dist \
  /nix/store/n6b20vyda8k4maph42d7mf8i8nc5gn5y-python3.14-pyinfra-3.9.2 \
  /nix/store/5xns7ibc30zqln684k2p06sm7fjff9k9-python3.14-pyinfra-3.9.2-dist \
  /nix/store/df8ihqn4v3mqkpmkqhwwps9kqxnjq63r-python3.13-pyinfra-3.9.2 \
  /nix/store/wf2318vnrjq4mah6m53nv9incybg8nl5-python3.13-pyinfra-3.9.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f72sspsk13vm3lhbcjyigb3ygj2n746y-python3.13-types-paramiko-5.1.0.20261125-dist \
  /nix/store/30wrirvpgg1nwl3r9bdbyskiifrh9d12-python3.13-pyinfra-3.9.2 \
  /nix/store/76p8rqnj8q966z27qhs92lhqhs097bik-python3.14-types-paramiko-5.1.0.20261125 \
  /nix/store/p59yi45cmy9kb04cng1g89n7fj0n0fdx-python3.13-types-paramiko-5.1.0.20261125 \
  /nix/store/gkp6whmm5j278l30s7i39xw1gdyw24rp-python3.14-pyinfra-3.9.2 \
  /nix/store/rhxfa68mfn7y6q81wh4iq3kp246zpfg7-python3.14-pyinfra-3.9.2-dist \
  /nix/store/04bimsb5qj5rxlnrvillis0yhvycrix3-python3.14-pyinfra-3.9.2 \
  /nix/store/pq9063p6q7l34mdnimxq5sqx0gwlzm6g-python3.13-pyinfra-3.9.2-dist \
  /nix/store/6421sr9110663cn988b98n5dspm0v857-python3.14-types-paramiko-5.1.0.20261125-dist \
  /nix/store/9ap0aq0gr10xr4g7zbra2jzlnxdqm1kn-skypilot-0.12.0-dist \
  /nix/store/pshl1yagh9y9s4r9l4p4c8fgsr7zlxzg-python3.14-pyinfra-3.9.2-dist \
  /nix/store/0kgz8k591yynb6cc4n7xli2wr2h89bsi-skypilot-0.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.types-paramiko
- pyinfra
- python314Packages.types-paramiko
- python313Packages.pyinfra
- python314Packages.pyinfra
- skypilot

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.types-paramiko
- python314Packages.pyinfra
- python314Packages.types-paramiko
- pyinfra
- python313Packages.pyinfra
- skypilot

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- pyinfra
- python313Packages.pyinfra
- python313Packages.types-paramiko
- python314Packages.pyinfra
- python314Packages.types-paramiko
- skypilot
