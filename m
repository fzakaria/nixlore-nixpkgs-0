From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.junos-eznc: 2.7.6 -> 2.8.3
Date: Sat, 07 Nov 2026 12:12:48 +0000
Message-ID: <523970.c6706785872@nixpkgs.nixlore.dev>
In-Reply-To: <523970@nixpkgs.nixlore.dev>
References: <523970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523970#issuecomment-6706785872
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 523970`
Commit: [`69215935915d56b652869b2ac40c24ad9c1b9a02`](https://github.com/NixOS/nixpkgs/commit/69215935915d56b652869b2ac40c24ad9c1b9a02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69215935915d56b652869b2ac40c24ad9c1b9a02..pull/523970/head))
Merge: [`2108acb7671b5d1783b5e8307080d6ac39fb3dae`](https://github.com/NixOS/nixpkgs/commit/2108acb7671b5d1783b5e8307080d6ac39fb3dae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42370117849/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gjy88xiqcbbnj0rg0j1g88lrpyffdvy6-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/dg2wxaavqkizvvdzmfmmbb0sgqc0hyay-python3.13-netutils-1.19.2 \
  /nix/store/24yynffqkn0lyiks2llv0rdc8r518xsq-python3.13-napalm-5.1.0-dist \
  /nix/store/hjybfxlnh550svpcrk09r5gi0x9vzhp4-python3.14-napalm-5.1.0-dist \
  /nix/store/vw3r1cl4h0ya5qq35x6h7qfsskxqxl4y-python3.14-napalm-procurve-0.7.0 \
  /nix/store/x2yra1768ampj3485mxaidwxgakvh9kf-python3.14-junos-eznc-2.8.3-dist \
  /nix/store/syp08p98xrd93rl1p0pynkl2rfkl217y-python3.13-napalm-ros-1.2.6 \
  /nix/store/qdsxld0w9vi94zsm0fryhzkxg16bnz9p-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/71s2lwmzhdssfk644rvb2ggqd7bnkn2h-python3.14-netbox-facts-0.1.1 \
  /nix/store/7rap30gjgb4gmrj1113c77mqgncxvax7-python3.14-netutils-1.19.2-dist \
  /nix/store/sssi7l2mihasp387bgds5qih9c85bn1j-python3.14-napalm-ros-1.2.6 \
  /nix/store/5yp0dzy2qf7kdlzgfirw9smpm8441qqi-python3.13-junos-eznc-2.8.3-dist \
  /nix/store/bb1i2fs5fm5s64awz1hdr48m47qlaayp-python3.13-junos-eznc-2.8.3 \
  /nix/store/8hzpl2x6kk39iccylv30zrnilil2w2i4-python3.14-napalm-ros-1.2.6-dist \
  /nix/store/ih0c8bs7dp60gybz93ybi5y6yk8mbk1q-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/k6ynsrnksymrpszjclbjgwsd6fn9f7cg-python3.14-junos-eznc-2.8.3 \
  /nix/store/rd6byfc4qgg03nrp6svhbq000j574y4d-python3.13-napalm-ros-1.2.6-dist \
  /nix/store/6fk5bhb7ayl8ys66g42dqpw3mvkh5bj6-python3.14-napalm-5.1.0 \
  /nix/store/3jvgf7pvihwiwy02jfmgfw63l1f5fvk5-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/fz6akv86fmvc9i09m2iifc35jydha95h-python3.14-napalm-5.1.0 \
  /nix/store/kcadrg2v4wamz8az1vihhqmjjjp9ak3c-peering-manager-1.10.4 \
  /nix/store/55svyjshdklq4mfk39ihqvmfrnx1qhm7-python3.14-napalm-5.1.0-dist \
  /nix/store/nsbw8sxkkjakb0ilbia1fshkjc9yikjf-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/1lpp28grf503ayjm0zwl3ip2j30jaxyr-python3.14-netutils-1.19.2 \
  /nix/store/0c34midymckznx5zimgmsdybd7ksmhy1-python3.13-netutils-1.19.2-dist \
  /nix/store/sywdv8bvhb6b86f7gcxix8s9xh87p6ax-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/0vhlil23l22yjbx601wb54fkj8n92xhh-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/qpgplgi8myv0yi90dkl5v3j25rxcf21h-python3.13-napalm-5.1.0 \
  /nix/store/zbalqawydvqnlzlfz7p7pnxpxrjj0qrf-python3.13-napalm-procurve-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v6k1dvkvr39av7h88sk2hz6zff1yi9fz-python3.14-napalm-5.1.0-dist \
  /nix/store/26p65f7f6kjw1dnap6nmmfxhpgz1rgmf-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/r1x042yb4hrmb3bravpj9m503999sm28-python3.14-napalm-5.1.0 \
  /nix/store/jg741c3hvdzpghjal0mnsgpbdsk5iv83-python3.13-junos-eznc-2.8.3-dist \
  /nix/store/znd656psqcvgxlahc6pmcfxahmh64p2j-python3.14-napalm-5.1.0 \
  /nix/store/cx9b67rmraxw5lc5xqg0x9xgq3a8aldb-python3.14-napalm-ros-1.2.6-dist \
  /nix/store/gdkjdn7lhycvc0dpzpd92z9k9vz2gd1n-python3.13-napalm-procurve-0.7.0 \
  /nix/store/zj3dadhn3hjxvd5ldpmb7nl457b2qnjb-python3.14-napalm-5.1.0-dist \
  /nix/store/p2jg7q55qbg0lbjvdiqk7d31j2lyyj1m-python3.14-junos-eznc-2.8.3-dist \
  /nix/store/2hr5xhhiw66fzdc3w14hry7pkgz6x8ry-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/gzp04ripr2azrrkxxby24kz7ja92dbyb-python3.14-netutils-1.19.2-dist \
  /nix/store/hzhr88rxssgcc2xq5f5m894c6annvwn6-python3.13-netutils-1.19.2 \
  /nix/store/n8wr02msc8jj76wh21iy91wmwkyy6g64-python3.13-netutils-1.19.2-dist \
  /nix/store/r71r930q707ia5ark56dy34lw34grp4x-python3.13-napalm-ros-1.2.6-dist \
  /nix/store/ks563vv6n5blzpykid6g62jgwlmld1ni-python3.13-napalm-ros-1.2.6 \
  /nix/store/gj5qyb30y6nixirx1zz8gxyvm6wynbgm-python3.14-netbox-config-backup-2.2.3 \
  /nix/store/g3jwwxmnsbwdzsjcwpcckdlcac524dqx-python3.14-napalm-ros-1.2.6 \
  /nix/store/0sp51zs3g5qv727zgcvz8j0znis4rqdl-python3.13-napalm-5.1.0 \
  /nix/store/anvf2jphgy6w7b5b07s0b642x4vwj2n0-python3.14-netutils-1.19.2 \
  /nix/store/lv984wk7c82gd6wpx0r9dam50cjhqhc2-python3.13-junos-eznc-2.8.3 \
  /nix/store/jfkf31n6p7jlv7bzawhqbnas6vg6vdyi-python3.14-netbox-facts-0.1.1 \
  /nix/store/74qjgvidbxd2m5l5gb7kg9il8swa1n81-peering-manager-1.10.4 \
  /nix/store/aqrqb4x85r1p7cggic87bzxwgpfp6lhv-python3.14-junos-eznc-2.8.3 \
  /nix/store/b0qm4n5206p3ysfrxzpqqmh22ixwdy3v-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/hi9cyhm2w9x5z4a8wax6i4nxlg0sjrla-python3.14-napalm-procurve-0.7.0 \
  /nix/store/061pfpphkkrwgqdc3gbwb3f2nrhgz8vm-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/c22f1vj11sxw32frd0fzd7hgjg0sfjqj-python3.13-napalm-5.1.0-dist \
  /nix/store/0agnli4kwlaah0829r2kb3dfwm8ggxcq-python3.14-netbox-config-backup-2.2.3-dist \
  /nix/store/n69iv194hk019jkdk1cc23x5r2ifad5w-python3.14-napalm-procurve-0.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rd3qimy7s6p67xlqwymllrcp7wvpmv02-python3.14-junos-eznc-2.8.3-dist \
  /nix/store/d656j3vwh1ppr0fq2ha8s2yi24l07gc7-python3.14-napalm-5.1.0 \
  /nix/store/7axjwf5hacg2f00mxgj6gsg72pyapw2f-python3.14-napalm-procurve-0.7.0 \
  /nix/store/7fx9rk60nzidnql3cf9hbb18z5qk8b92-python3.14-napalm-5.1.0 \
  /nix/store/bs8kh6fzq6p11bfzgh10ldb0fp1rcl96-python3.14-netutils-1.19.2-dist \
  /nix/store/hgg3vs1h7l90sgwf591zc8pkxx0yx3hp-python3.13-netutils-1.19.2-dist \
  /nix/store/195jkr8kyhdqn0x74kb16zlbrknb3xmd-python3.13-junos-eznc-2.8.3 \
  /nix/store/2m87gdv60w4ijhn7iykwb2l8w2kjk314-python3.13-napalm-5.1.0 \
  /nix/store/mj9hdh59fayn784l7lafk4b8ly5n6v0p-python3.13-napalm-procurve-0.7.0 \
  /nix/store/xv0ql0akmc38n0k93m10cca9m5ik6l1w-python3.13-netutils-1.19.2 \
  /nix/store/idss7lp3n01g58ma490hvhy9v3lgf769-python3.14-napalm-5.1.0-dist \
  /nix/store/2dqzx7y2sp15q9zfl5rj0zkihv8h3ziq-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/p4nmj8rvr4yyl8ris9y4g2amgvf0i1iy-python3.13-junos-eznc-2.8.3-dist \
  /nix/store/7r542sa19ivmnw9mjlfbhwyqjna23hnq-python3.14-netutils-1.19.2 \
  /nix/store/3wysam2k4ghwpbzvbpyr5s6wwp0469fq-python3.13-napalm-5.1.0-dist \
  /nix/store/9krlawmxizx50y3dffdchgmvi0c20jw5-python3.14-junos-eznc-2.8.3 \
  /nix/store/a5hbi436jisihyk20w7r3hq75zbvqbqd-python3.14-napalm-5.1.0-dist \
  /nix/store/j8z1cna50zr4r7rvr1nqbgx4sqk8hnlv-python3.14-napalm-procurve-0.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- napalm
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-config-backup
- python313Packages.junos-eznc
- peering-manager
- python313Packages.napalm
- python313Packages.netutils
- python314Packages.junos-eznc
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-ros
- python314Packages.napalm-ros
- python314Packages.netutils
- python314Packages.napalm
- python314Packages.napalm-hp-procurve

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- napalm
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-config-backup
- python313Packages.junos-eznc
- peering-manager
- python313Packages.napalm
- python313Packages.netutils
- python313Packages.napalm-hp-procurve
- python314Packages.junos-eznc
- python314Packages.napalm-hp-procurve
- python313Packages.napalm-ros
- python314Packages.netutils
- python314Packages.napalm
- python314Packages.napalm-ros

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- napalm
- python313Packages.junos-eznc
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.netutils
- python314Packages.junos-eznc
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.netutils
