From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ezdxf: 1.4.4 -> 1.4.5
Date: Fri, 30 Oct 2026 10:21:31 +0000
Message-ID: <579481.c6520391831@nixpkgs.nixlore.dev>
In-Reply-To: <579481@nixpkgs.nixlore.dev>
References: <579481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579481#issuecomment-6520391831
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579481`
Commit: [`b03fe6b0aa892237dd6082583c6bcd385754d8b5`](https://github.com/NixOS/nixpkgs/commit/b03fe6b0aa892237dd6082583c6bcd385754d8b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b03fe6b0aa892237dd6082583c6bcd385754d8b5..pull/579481/head))
Merge: [`b333a70c79d794334040e28eccac6b0c37c6bdd8`](https://github.com/NixOS/nixpkgs/commit/b333a70c79d794334040e28eccac6b0c37c6bdd8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41033320472/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6dk4pgn7qr4xdr48pc4qcqd74z7j2j18-python3.13-ezdxf-1.4.5 \
  /nix/store/cng2xz6f3v821ygg4462rav0kajnklwj-python3.13-ezdxf-1.4.5-dist \
  /nix/store/937yq4j3hnv7nzhqp639mrhhscidadaa-openmotor-0.6.2 \
  /nix/store/hk2cj00b4pxm9fbvy9wxavs3rr8cyds4-rayforge-1.11.2 \
  /nix/store/gdgj3y4rbl64s4wgb95h6zn2nwgaxk71-openmotor-0.6.2-dist \
  /nix/store/54m0mjrv4bh522wrcaqpd22rxx68dk6a-rayforge-1.11.2-dist \
  /nix/store/v1capn3m38sh9n49zqvqxz9djfvxyss0-python3.13-pystrich-0.20 \
  /nix/store/6v1z13016y7qmlhxigf9fnmlblmar9yb-python3.13-pystrich-0.20-dist \
  /nix/store/bj07l6xdc6l4f6d89dlir0masn2iyvhi-python3.14-pystrich-0.20-dist \
  /nix/store/s54a0x893v8fia919ysgqbwsc3mxkp2l-python3.14-ezdxf-1.4.5-dist \
  /nix/store/vp77smi823r9ykiq9sbl0vhcg65dighs-python3.14-ezdxf-1.4.5 \
  /nix/store/hdjsxjvqgxdc0kl161ff93yxgs098xx6-python3.14-pystrich-0.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/653b63201b5rqffs6yz5krd13afnm4kv-python3.13-ezdxf-1.4.5-dist \
  /nix/store/i0gyzbx6vbnb7r4yjwdz9mp8llyqv5ky-python3.13-ezdxf-1.4.5 \
  /nix/store/6fbyf7z6m2c4s1nrfvnfnj5m5yvczp00-python3.14-pystrich-0.20-dist \
  /nix/store/321n7xlyzbcljwi4lm10ndqn4x8790hg-python3.13-pystrich-0.20 \
  /nix/store/af6ydalbciwsvy064lypxcsmynajii4v-python3.14-ezdxf-1.4.5-dist \
  /nix/store/bhlaf030isk4pz6bcn207dmwz7fbk5vq-rayforge-1.11.2-dist \
  /nix/store/vjgcrha9ax5582aalw76vjhlsrn528br-openmotor-0.6.2 \
  /nix/store/gj2vfmddhrkfdhxzljpkgcv0218664s1-openmotor-0.6.2-dist \
  /nix/store/pdl6p0ms2l8r3qkf8nvsyn689r2x36qq-python3.13-pystrich-0.20-dist \
  /nix/store/6arbrbcma7dpval42l79nlj3jvmayrk6-python3.14-pystrich-0.20 \
  /nix/store/6jbh2pk679y0v03n10ac0aabj4a649s6-python3.14-ezdxf-1.4.5 \
  /nix/store/w8awm7p7krf65r67y6m7dj46l34zl7ak-rayforge-1.11.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qc3w5gfkmnbfv0xqib7kcn476z5hz9yd-python3.14-ezdxf-1.4.5-dist \
  /nix/store/a47cvrypcxsa8khrwgxi1hdf9a2ydgwi-python3.13-pystrich-0.20 \
  /nix/store/w762g1837p2b64xhkplivjb5gyp4vznk-python3.13-ezdxf-1.4.5 \
  /nix/store/l5vlzfaiyng8xx1kqszfjiaydfa3y5y1-python3.13-ezdxf-1.4.5-dist \
  /nix/store/izyc6va54p8mgngnxznvns3lxf0plfh2-python3.14-pystrich-0.20-dist \
  /nix/store/1d683063zji5fjln5armr6vi675hym7a-python3.13-pystrich-0.20-dist \
  /nix/store/bi2vx89xark20n748wjfh79spamd9bcj-python3.14-ezdxf-1.4.5 \
  /nix/store/y916p3vwxir7i2xmnnrc6x9cd0p942k9-python3.14-pystrich-0.20
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- meerk40t

  :white_check_mark: 6 packages built:

- python313Packages.ezdxf
- python313Packages.pystrich
- python314Packages.ezdxf
- python314Packages.pystrich
- openmotor
- rayforge

---
### `aarch64-linux`

  :x: 1 package failed to build:

- meerk40t

  :white_check_mark: 6 packages built:

- python313Packages.ezdxf
- python313Packages.pystrich
- python314Packages.ezdxf
- python314Packages.pystrich
- openmotor
- rayforge

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- meerk40t
- openmotor

  :white_check_mark: 4 packages built:

- python313Packages.ezdxf
- python313Packages.pystrich
- python314Packages.ezdxf
- python314Packages.pystrich
