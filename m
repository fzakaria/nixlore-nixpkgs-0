From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpa2cm: 1.0.4 -> 1.0.7, modernize, add ngi team
Date: Fri, 12 Jun 2026 07:54:29 +0000
Message-ID: <530856.c4688889036@nixpkgs.nixlore.dev>
In-Reply-To: <530856@nixpkgs.nixlore.dev>
References: <530856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530856#issuecomment-4688889036
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 530856`
Commit: [`800cff079a82aca47bf39a99a6a194c8f36fa4e2`](https://github.com/NixOS/nixpkgs/commit/800cff079a82aca47bf39a99a6a194c8f36fa4e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/800cff079a82aca47bf39a99a6a194c8f36fa4e2..pull/530856/head))
Merge: [`ca2c78a91cd3c6149c66c70070f8740c22512243`](https://github.com/NixOS/nixpkgs/commit/ca2c78a91cd3c6149c66c70070f8740c22512243)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/27402313195/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/10pjnyqg614qkdm63qpk567qsfid6njz-quick-sasl-0.13.2 \
  /nix/store/ayx8dcj1zg3aczd3a4jjm92kz03a7g67-quickmem-0.3.0 \
  /nix/store/9chaz33d82ddlsl7h4k25yx4vbmsl39b-arpa2common-2.6.4 \
  /nix/store/vsd41gmsp4jw0n613b1av4p5hmavvf9d-steamworks-0.97.2 \
  /nix/store/4qxz9y09rr7r8fjdpqjqvf1k5bzj5jir-quickder-1.7.1 \
  /nix/store/f2mb9vkv5hj6c7r5vbza2p6xgf8gn332-arpa2-leaf-0.2 \
  /nix/store/i7im5vzs6x45ardl8z5ibqcpz7fk30q2-lillydap-1.0.1 \
  /nix/store/jwak5vy0fxq6r6b0v70m6mig0w8i5jys-tlspool-0.9.7 \
  /nix/store/h8qxmns9j9c5zwxgiyn352b4qzk0rjm4-arpa2cm-1.0.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/pc2ldqny02s243wp074aqf5dyjzg8xw4-tlspool-0.9.7 \
  /nix/store/4lpzkrcxzq4pad0307a4gvixl9kbbvah-steamworks-0.97.2 \
  /nix/store/v47zrmdm1873yx7fb33x9m5mrgdlkkga-lillydap-1.0.1 \
  /nix/store/0z2l192wrcxkvvlslcdkp6nhp2l8hwip-arpa2common-2.6.4 \
  /nix/store/g55avl0mjx84dddyy58x90qpndajyz6m-quick-sasl-0.13.2 \
  /nix/store/7p11m7d57xikfx6j6sz05rnrpdpqmk24-arpa2cm-1.0.7 \
  /nix/store/xzi994yfjvkl5y907mmxh2wqp7yl3ag4-quickder-1.7.1 \
  /nix/store/gyjfmgakaki5xax9y1hklqy0919dnpvg-arpa2-leaf-0.2 \
  /nix/store/kjyxg7kpwpj3v9xmw1jamwfblwcgxhaa-quickmem-0.3.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/vdl3d04s0hily9dmjzl0qcaw3k5f22wb-arpa2cm-1.0.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/h6g04ngs1ssbv86f38hamambqgkgkj0r-arpa2cm-1.0.7
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- arpa2-leaf
- arpa2cm
- arpa2common
- lillydap
- quick-sasl
- quickder
- quickmem
- steamworks
- tlspool

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- arpa2-leaf
- arpa2cm
- arpa2common
- lillydap
- quick-sasl
- quickder
- quickmem
- steamworks
- tlspool

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- arpa2cm

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- arpa2cm
