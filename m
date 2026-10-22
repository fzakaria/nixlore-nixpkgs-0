From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librepo: 1.20.0 -> 1.22.1
Date: Thu, 22 Oct 2026 13:33:40 +0000
Message-ID: <564563.c6342061219@nixpkgs.nixlore.dev>
In-Reply-To: <564563@nixpkgs.nixlore.dev>
References: <564563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564563#issuecomment-6342061219
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564563`
Commit: [`04fbc4ae3a62eaf69464c55be116d76363658d72`](https://github.com/NixOS/nixpkgs/commit/04fbc4ae3a62eaf69464c55be116d76363658d72) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04fbc4ae3a62eaf69464c55be116d76363658d72..pull/564563/head))
Merge: [`0a48a2f05ce05ffd5607817d9fe9f6e2ab1780d1`](https://github.com/NixOS/nixpkgs/commit/0a48a2f05ce05ffd5607817d9fe9f6e2ab1780d1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39781065335/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/00p2nxswaaqz2wad73x44qqlg6nqirwd-dnf5-5.4.6.0 \
  /nix/store/r98l35md8q1j5lnijv6p9pp0x5393dlp-librepo-1.21.2-py \
  /nix/store/580l949hfcd2wzb3rq4kzrn03h1i4zfk-librepo-1.21.2-dev \
  /nix/store/08csb2vi9hn5yhmbyn8mjw9rblklysll-librepo-1.21.2 \
  /nix/store/7g98s134hvpwpavsfycchk10np9h5fh6-rpm-ostree-2026.1-devdoc \
  /nix/store/5g5pyk04yr75x7d6gmhq45711ns4rymh-python3.13-dnf4-4.24.0-py \
  /nix/store/5fgfgq6q5lpqd2s4m7i46241dz5f8yr8-python3.14-dnf4-4.24.0 \
  /nix/store/nlpidyvsqpm72yncbjp2jhfi246z4pg6-librepo-1.21.2 \
  /nix/store/ncwsk0azfd6yvml383jk24wpv6zc94bx-python3.13-dnf4-4.24.0-man \
  /nix/store/h4lqpiwj96c29a4ndsmrlqd03qgmqddf-microdnf-3.10.1 \
  /nix/store/l0aj5mdkxi4xzlmflm0b46j37xg0ack6-rpm-ostree-2026.1 \
  /nix/store/h4k4lac8p6m2xljkfczfgp4snn7m4ijs-dnf4-4.24.0 \
  /nix/store/zzv2m5y74kh5zpamgw33ki5yrnmjqz79-libdnf-0.76.0-dev \
  /nix/store/3arvq05adfrmp80x6lmzgwkdw1zni1gw-python3.14-dnf-plugins-core-4.10.1 \
  /nix/store/rd0cb7kl97nk6z93yqzwlyhlifki9ckb-python3.14-dnf4-4.24.0-py \
  /nix/store/763pk6vrs9np2y73agdrffip24grf0s4-libdnf-0.76.0 \
  /nix/store/wja6pf39x2ws1rfxy54ji1891y225fqm-python3.13-dnf-plugins-core-4.10.1 \
  /nix/store/pj2l1bxsvnxqvjjcgr3z378c3f3ag9la-python3.14-dnf4-4.24.0-man \
  /nix/store/maq1vnldzdk4arph3bya779iyw48akkq-rpm-ostree-2026.1-dev \
  /nix/store/kzyri6nhxd7djgi5gg63f06dd77fwq79-librepo-1.21.2-py \
  /nix/store/yyrj8k5qkj9jkn1f88xagajpkmzg043c-libdnf-0.76.0-py \
  /nix/store/5mhpjnf9i61pxh126ypvm6q54iabkakp-python3.13-dnf4-4.24.0 \
  /nix/store/lqh1kxxn5dj621gfl3nmh3fhfkg119p6-python3.13-dnf-plugins-core-4.10.1-man \
  /nix/store/z7rw101084jlg45b1dzigf3cgl2413zg-libdnf-0.76.0 \
  /nix/store/0jgd1k7ak7v5115m04r4naxdbmv9zjgn-dnf4-4.24.0-py \
  /nix/store/pnzqbwiwly0q3lvyf9w3f2a95g85rv9q-libdnf-0.76.0-py \
  /nix/store/baarwryqq0wzw207ig2lck5qx30k8lch-dnf5-5.4.6.0-man \
  /nix/store/4qgyyx80bf6j2xhm7xr39p6jh76b94fd-libdnf-0.76.0-dev \
  /nix/store/ygrlw1zbqlv4ak3smbi0a4rhy3ryfjki-python3.14-dnf-plugins-core-4.10.1-man \
  /nix/store/cq0xrwfm4cxry6hnsxgyxjzamybyvikh-librepo-1.21.2-dev \
  /nix/store/mhyf6cyvvnwfq05zzxiig72yw1qnx606-rpm-ostree-2026.1-man \
  /nix/store/fyk6zwawy7qmpp8bq8c7i9i00y8w61dj-dnf4-4.24.0-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3fvhcns6gnmw0iwccp9iaypgi8p6y7dp-libdnf-0.76.0 \
  /nix/store/d0ay1fxjyw0c11i2wa29zw91hmgpa8y7-python3.14-dnf-plugins-core-4.10.1 \
  /nix/store/6kmmayl75kixbvp74j8cjc0y9s0k4b00-rpm-ostree-2026.1-man \
  /nix/store/yz61f6q6n4f55zpbl43g9fxn3zxa9325-librepo-1.21.2-py \
  /nix/store/dmpd01j3p74zg4hgmszadi9dp1pp06vz-rpm-ostree-2026.1-dev \
  /nix/store/74lnigqb62m2fm3v9dbpb8zg8wcnv1hg-librepo-1.21.2 \
  /nix/store/cv3r10aws443lrzpd8af83vcjvj1kn54-microdnf-3.10.1 \
  /nix/store/ksjssq32j92rdy99gq4vy18m9laf7imx-librepo-1.21.2-dev \
  /nix/store/17ia307s50i9hkpif553n7w0v1kwnp9a-libdnf-0.76.0-py \
  /nix/store/69nk4d25mfsgpm2b3jc85za97bws8l24-rpm-ostree-2026.1 \
  /nix/store/0q0xravkkh0zsk6s5ipfcvgsw81kvyk0-librepo-1.21.2 \
  /nix/store/8kjyjs0qhqp05g41322p680w1aagxb48-python3.13-dnf4-4.24.0 \
  /nix/store/2gb2d1vig3cgx97kqrsyfwp7pkj77793-python3.14-dnf4-4.24.0-py \
  /nix/store/lal3vvhd7h38azfvkg763wg00xhah3cd-python3.13-dnf-plugins-core-4.10.1-man \
  /nix/store/fmg0q0rcj7yh3d46ggmwh0q8prm9mxxn-librepo-1.21.2-dev \
  /nix/store/zr3b4p5xzvchlks155w8gw8np9p3x2zk-python3.13-dnf4-4.24.0-py \
  /nix/store/j9xh88p7xsca6rpbigd1bvz1hmmp8dk3-python3.14-dnf-plugins-core-4.10.1-man \
  /nix/store/ih6nvmz2dwsrkhxsg655k27gr9kpdcgy-rpm-ostree-2026.1-devdoc \
  /nix/store/3wn97hsq7rl73x7svplkra5nl7g8rffn-libdnf-0.76.0-dev \
  /nix/store/8aagg0rlcgs8dxkqb1q8q8nzd7ia5vvz-libdnf-0.76.0-py \
  /nix/store/1didb3bv9z4nrifp0z6l4s3js0ymkcmf-libdnf-0.76.0-dev \
  /nix/store/vdi1670qv6p5ycq4mbzypnh5xpm7rgly-python3.13-dnf-plugins-core-4.10.1 \
  /nix/store/gl30y1qzqq5q3ybqlyibl5xiai4v2nv3-python3.13-dnf4-4.24.0-man \
  /nix/store/i31v51bv6hs2m6plj2vln2phfb7h87vc-dnf5-5.4.6.0 \
  /nix/store/r7cpzqws0rn3m3wc5x1pdnshnyk2bwcm-python3.14-dnf4-4.24.0-man \
  /nix/store/cnn6vjzbfvnsw449r7cfg9zd5cfnyjwf-dnf4-4.24.0 \
  /nix/store/z8hng1r9n7za4v8kf3jzalx2ijd3lc20-dnf4-4.24.0-py \
  /nix/store/1d4d988yhvf073li7xm808cnhj65bh7q-dnf5-5.4.6.0-man \
  /nix/store/2nki16vv60dspvx5azbzw5ywpwp4rfw2-python3.14-dnf4-4.24.0 \
  /nix/store/1p2s4an1v5wv5jhm7j9npmk1dmrfbyds-libdnf-0.76.0 \
  /nix/store/sqm9jqh47v0cj14dffd4kxg6ijywgzzz-librepo-1.21.2-py \
  /nix/store/da8mcsg736s12j68w1vlhnhh22g9k0r3-dnf4-4.24.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- dnf-plugins-core (python314Packages.dnf-plugins-core)
- libdnf (python314Packages.libdnf)
- librepo (python314Packages.librepo)
- dnf4
- dnf5
- python313Packages.dnf4
- python313Packages.libdnf
- python313Packages.dnf-plugins-core
- python314Packages.dnf4
- python313Packages.librepo
- microdnf
- rpm-ostree

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- dnf5
- libdnf (python314Packages.libdnf)
- librepo (python314Packages.librepo)
- dnf-plugins-core (python314Packages.dnf-plugins-core)
- dnf4
- python313Packages.dnf4
- python313Packages.libdnf
- python313Packages.librepo
- python314Packages.dnf4
- python313Packages.dnf-plugins-core
- microdnf
- rpm-ostree

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
