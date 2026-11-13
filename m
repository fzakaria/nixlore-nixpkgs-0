From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepl: 1.32.0 -> 1.33.0
Date: Fri, 13 Nov 2026 07:10:58 +0000
Message-ID: <587495.c6846635553@nixpkgs.nixlore.dev>
In-Reply-To: <587495@nixpkgs.nixlore.dev>
References: <587495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587495#issuecomment-6846635553
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587495`
Commit: [`9ee817662f30f6b55b43ab82de0774ca11471a13`](https://github.com/NixOS/nixpkgs/commit/9ee817662f30f6b55b43ab82de0774ca11471a13) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ee817662f30f6b55b43ab82de0774ca11471a13..pull/587495/head))
Merge: [`2f1d23936eb488b8bf9cbe5314785acda5de9995`](https://github.com/NixOS/nixpkgs/commit/2f1d23936eb488b8bf9cbe5314785acda5de9995)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43382208563/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ni39jjn7rg0jbdqfidxm4rsnpq569cxk-python3.13-reptor-0.35-dist \
  /nix/store/w213vqrsn2kgn2z7j0r5704wlw7p98qa-python3.13-deepl-1.33.0 \
  /nix/store/c6ka4bdg3ndgq84l5md8v2k0bmhlb3dz-python3.14-reptor-0.35-dist \
  /nix/store/598anblvyvw5kkb6jn00cvl8pzdz8vkn-python3.14-reptor-0.35 \
  /nix/store/qm9kyxrjp095fylh5iviixi57bz2qcpy-python3.13-reptor-0.35 \
  /nix/store/67scnvi311zdra38yx5hchlp6c9y6p8d-python3.14-deepl-1.33.0 \
  /nix/store/kmpnkyycjb6xak111gsf5gm7b84rkyiy-python3.14-deepl-1.33.0-dist \
  /nix/store/6l4rsgi1i7iv4mwydjxd99j500lx741w-python3.14-reptor-0.35 \
  /nix/store/9klpmq2im0vgfi7v75pdpgp1vwax3my2-python3.13-deepl-1.33.0-dist \
  /nix/store/iajx5b52avmc5sxg2iqg9yj23wrj410w-python3.14-reptor-0.35-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wq2hqbq36agf28p3zxz6g3g542nbcqd4-python3.13-deepl-1.33.0 \
  /nix/store/rgzvl3wnyzylq9k0d5bipi8dr2xi17b5-python3.14-reptor-0.35-dist \
  /nix/store/c8vv5krxq289h8f2ygikqffx124rbl0b-python3.14-reptor-0.35-dist \
  /nix/store/xnqym1qi76430haqj3cmp59s5jli0l0a-python3.14-deepl-1.33.0 \
  /nix/store/8v7kd508nlj7y967fsp842sfiiq4vxjv-python3.14-deepl-1.33.0-dist \
  /nix/store/2897faj90a8faav5mva8n9lxnya2m95j-python3.14-reptor-0.35 \
  /nix/store/xm5qblymqd9njk0a7cic40c8hl2pd25q-python3.13-reptor-0.35-dist \
  /nix/store/g0krrhkqrly2kai3w237mnc1zlyrhf57-python3.13-deepl-1.33.0-dist \
  /nix/store/b7vhm2d26sm5g9c26kmivbgw0dskysza-python3.14-reptor-0.35 \
  /nix/store/wkm12cpgm5yfw0jn6cry6y6m2ss7h4hg-python3.13-reptor-0.35
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s1k5cljm4fyi2syyxv285asg9r0wkqnx-python3.14-deepl-1.33.0-dist \
  /nix/store/ls5bmz21lpai2vscc3cscpzrk8wfmhdd-python3.13-reptor-0.35-dist \
  /nix/store/jc9bl4z3ab3iy5v26v4x45vg2666angq-python3.14-reptor-0.35-dist \
  /nix/store/q83q26zwp3hfzwak7dp3ilbv40as1vm0-python3.14-deepl-1.33.0 \
  /nix/store/cqjlchdpi0nn6h3hkk39ngji2m10483r-python3.14-reptor-0.35-dist \
  /nix/store/81phi0cxs330v8kyawd0pm6jnnczc7m5-python3.14-reptor-0.35 \
  /nix/store/2a5b82hmn4z4achxgaksyq06v3flcsjf-python3.13-deepl-1.33.0 \
  /nix/store/im4c1kzb671spsa1w15hmvqngg2s1x65-python3.13-deepl-1.33.0-dist \
  /nix/store/71wkcl5pswyqnvxxd4p8i99j274byca2-python3.14-reptor-0.35 \
  /nix/store/93ndydqcapdm5w7cwsfbhsw3rs2ddyld-python3.13-reptor-0.35
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.deepl
- python314Packages.deepl
- python313Packages.reptor
- python314Packages.reptor
- reptor

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.deepl
- python314Packages.deepl
- python314Packages.reptor
- reptor
- python313Packages.reptor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- python313Packages.deepl
- python313Packages.reptor
- python314Packages.deepl
- python314Packages.reptor
- reptor
