From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-parler: 2.3 -> 2.4
Date: Sat, 31 Oct 2026 04:13:43 +0000
Message-ID: <520979.c6538863450@nixpkgs.nixlore.dev>
In-Reply-To: <520979@nixpkgs.nixlore.dev>
References: <520979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520979#issuecomment-6538863450
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 520979 --eval local`
Commit: [`99d34dc9c03b378be8377265087219b4e3e552ba`](https://github.com/NixOS/nixpkgs/commit/99d34dc9c03b378be8377265087219b4e3e552ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99d34dc9c03b378be8377265087219b4e3e552ba..pull/520979/head))
Merge: [`b75e1f42168c0e83e5f8d8c6bf27998aec64c6fc`](https://github.com/NixOS/nixpkgs/commit/b75e1f42168c0e83e5f8d8c6bf27998aec64c6fc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41164704392/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5m45li0d6dbf2qc4kb2xka9ffg1n8247-python3.14-djangocms-alias-3.1.1 \
  /nix/store/47k98vnn0s3c47w8y5k46d1k1xcxpnmd-lasuite-docs-5.7.0-dist \
  /nix/store/x8730gr59w6hpb6ilizhs4hxq7mz3f58-python3.13-djangocms-alias-3.1.1 \
  /nix/store/hihs23s89gygv9gs6c4z3fvaa3x9avkg-lasuite-drive-0.19.0-dist \
  /nix/store/dfmzv8x81hg8zdhzgif4hxzqi1b7dip1-lasuite-drive-0.19.0 \
  /nix/store/11d5z0vqgzgqcvnzq8ad7ialfb4fvwr8-python3.13-django-parler-2.4 \
  /nix/store/fgnvk1fflk7ipwjsbvvrwqiy59acpnxr-lasuite-meet-1.36.3 \
  /nix/store/l7lp1d56habs728nkkgjlyj2dzvxn5sj-python3.14-django-parler-2.4-dist \
  /nix/store/5zrarzfscg2iydgi5d2rz2ksvsx7lywv-lasuite-docs-5.7.0 \
  /nix/store/6v8s1ay8fbzcvz6kadn17g3mj11ghv2j-python3.14-djangocms-alias-3.1.1-dist \
  /nix/store/yz5ic6qiaj9sqg5d7hxwy1y9zq6svrjy-python3.13-djangocms-alias-3.1.1-dist \
  /nix/store/lxwhscbihpqg7hh9cxyjn88glhriagzh-python3.14-django-parler-2.4 \
  /nix/store/f5dxii6byngdlj2pgnnwknm0ipfgz6c6-lasuite-meet-1.36.3-dist \
  /nix/store/fkq90byag3d15iwjxkxcbai605brfiwq-python3.13-django-parler-2.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ai2i6z96a6mnd29jajlpvjwp0kwvaip-lasuite-meet-1.36.3-dist \
  /nix/store/ymy91z85mqj4nnw9rkr4pdmz4rba23zk-lasuite-docs-5.7.0 \
  /nix/store/hdazr97bgfplz9pdnh86wsx77d01z91n-python3.14-django-parler-2.4 \
  /nix/store/3g48apbs4mf61yi815wawvi8rbznysm4-lasuite-docs-5.7.0-dist \
  /nix/store/4ziqyi9v3zlcva02vkjx0fg5abjmsfv6-python3.13-django-parler-2.4-dist \
  /nix/store/j7lh5pax202qrm40frbxil447c8cvnmv-python3.14-django-parler-2.4-dist \
  /nix/store/dpw7jqzqad47a4ak4f6ycf57kygyawx1-python3.13-django-parler-2.4 \
  /nix/store/cgy2fyjgiszyjrz8phd7mb811k5bgpdy-python3.13-djangocms-alias-3.1.1 \
  /nix/store/sajxbmf7x9103xsq6iqcp71zmp8fvvv3-lasuite-meet-1.36.3 \
  /nix/store/zz20facs47bb15xk5d927ibpkyrfb1ra-python3.14-djangocms-alias-3.1.1 \
  /nix/store/xcd7j4nbrqncdl9828ag87zym5yd5aw5-python3.14-djangocms-alias-3.1.1-dist \
  /nix/store/ns95ybxrw70pb361j2qkl8wilvpfr29k-lasuite-drive-0.19.0-dist \
  /nix/store/bbq7mxx4pmj0kd2jnbb37q0dsbiy84sa-lasuite-drive-0.19.0 \
  /nix/store/9ps2nkgk53v1qwvswlkv2bn779ydxzg5-python3.13-djangocms-alias-3.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/db4vaf666p1bc253i2q9xng4xa1sp88b-python3.13-djangocms-alias-3.1.1-dist \
  /nix/store/hh4znldd3vb245gzrhrl96yr2iyqpi7j-python3.13-djangocms-alias-3.1.1 \
  /nix/store/7yn43abqfad70w6hn2ymhi1653g3pgzi-python3.14-djangocms-alias-3.1.1 \
  /nix/store/z1jgwv5004xypz1bc92q0ra3c6ijq38j-python3.14-django-parler-2.4-dist \
  /nix/store/4jnqn03s1kyg8f5530v9fj58fjh2170n-python3.14-djangocms-alias-3.1.1-dist \
  /nix/store/g108mhmkblfm1r4w40zxq7pn9n20g263-python3.13-django-parler-2.4-dist \
  /nix/store/5zfzl01a2ksfc0ad3aawk9051mpyjqr5-python3.13-django-parler-2.4 \
  /nix/store/9dydi1j7r7simxxmq7sfg2ygp79chc0w-python3.14-django-parler-2.4
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- froide-govplan
- froide

  :white_check_mark: 7 packages built:

- lasuite-drive
- lasuite-docs
- lasuite-meet
- python314Packages.django-parler
- python314Packages.djangocms-alias
- python313Packages.django-parler
- python313Packages.djangocms-alias

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- froide-govplan
- froide

  :white_check_mark: 7 packages built:

- lasuite-docs
- lasuite-meet
- lasuite-drive
- python314Packages.django-parler
- python314Packages.djangocms-alias
- python313Packages.django-parler
- python313Packages.djangocms-alias

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- froide-govplan

  :white_check_mark: 4 packages built:

- python313Packages.django-parler
- python313Packages.djangocms-alias
- python314Packages.django-parler
- python314Packages.djangocms-alias
