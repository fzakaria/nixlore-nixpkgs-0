From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiredis: 1.5.0 -> 1.5.1
Date: Fri, 20 Nov 2026 22:54:22 +0000
Message-ID: <590651.c7052605292@nixpkgs.nixlore.dev>
In-Reply-To: <590651@nixpkgs.nixlore.dev>
References: <590651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590651#issuecomment-7052605292
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590651`
Commit: [`d766e369bf9cff59ca200ffbbf9a0d8fece9e1dc`](https://github.com/NixOS/nixpkgs/commit/d766e369bf9cff59ca200ffbbf9a0d8fece9e1dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d766e369bf9cff59ca200ffbbf9a0d8fece9e1dc..pull/590651/head))
Merge: [`949b2da7c996f3a62099cef0a9826bcc24fb9999`](https://github.com/NixOS/nixpkgs/commit/949b2da7c996f3a62099cef0a9826bcc24fb9999)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44824458902/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h6ffrh452py6f5phq27nc145scqygs10-pg-gvm-22.6.19 \
  /nix/store/lsrv4lrki66z1bbhygzidkv6ykr4xc5a-alive2-21.0 \
  /nix/store/k1b5kwc31p8y45020ginkhkjj1zi1a98-oven-media-engine-0.21.0 \
  /nix/store/wlqmxclmjsx7nx3x29midxp4w629p9l1-redis-plus-plus-1.3.15 \
  /nix/store/4f0s1vqzmdix3xzvxg1j8qpv2wpzkc3m-luanti-5.18.0 \
  /nix/store/3k315xiiw14xa55bky5yqx7ssiw7b5fy-relay-0.61.0 \
  /nix/store/wjgfqnws396vj81fjkcf6p2pxmrbmcl1-pg-gvm-22.6.19 \
  /nix/store/zmbrwfszag34nr168l8wwk5yay4zgcv5-relay-0.61.0 \
  /nix/store/zc4iawn6046m40xsq6hvkjn687zw2gp8-luanti-5.18.0 \
  /nix/store/20l8xlfd5xas461khhzgwipcpppdrcf7-openvas-scanner-23.52.12 \
  /nix/store/z71cjf4psnwjpkm4zw3mk7557hx5cdlb-unbound-1.26.2-lib \
  /nix/store/9s9y314iv8rli4x54w6wkqwmscqqk9ja-libjson-rpc-cpp-1.4.1 \
  /nix/store/rz6xc58i3rzabf9jswdkqk4sfnsnfyay-syslog-ng-4.12.0 \
  /nix/store/kylczz3643vbq6j5z09ncncsscy4zwh2-relay-0.61.0 \
  /nix/store/qfs0xlzpb2xspm2728hfdxf78c6ar8qh-ntopng-7.0 \
  /nix/store/2bna759ils4yzmj43f5mb8vg08cgnywb-pg-gvm-22.6.19 \
  /nix/store/m38vv3yfnvhksi734l3fih60xvdxxqbi-opensmtpd-table-redis-1.0.1 \
  /nix/store/s5fwz64isg8hj5q6ijsmn0mzg0gpi6br-collectd-5.12.0 \
  /nix/store/fhxfbic4g13qdhij1c2v7lv6ri2wy0in-ccache-4.14.3-doc \
  /nix/store/91v9lxdrzdyrzib5i73dvkkiqh010hks-ccache-4.14.3 \
  /nix/store/pym3357h5xp4rf519hfc9z9fjbrzn1ky-hiredis-1.5.1 \
  /nix/store/lql8c4q6mbwx36kx7b6m1zkcz7fa8dvm-pg-gvm-22.6.19 \
  /nix/store/nk28mjn2y7lg3l08jq7ixkfw4mw1v8ci-unbound-1.26.2 \
  /nix/store/fc4qimxk8vxbixk7a8lx8r903q7kgbh6-gawk-with-extensions \
  /nix/store/x8ggbnw1rqv7kmdf5b4kyp1vyhjj4g93-ollama-0.40.16 \
  /nix/store/p033aihlxh88fp4mrvkds0xw90xkyl2j-webdis-0.1.25 \
  /nix/store/z39klr4x79jrn95f7xnqidzvkxjggrc5-gawkextlib-redis-unstable-2022-10-20 \
  /nix/store/scw3wcj9kqdpnm0lc1d7n6nfm81ps4ly-ccache-links-wrapper-4.14.3 \
  /nix/store/yzaqxnknyd74zpgf6l9h7c1p5k2ymk94-syslog-ng-4.12.0-man \
  /nix/store/27c63xcwfipr00jlwk0qzm4yb7n4j1jl-unbound-1.26.2-man \
  /nix/store/bm9y1z76bnprdrfa522bih50nja4pcsg-gvm-libs-23.16.0 \
  /nix/store/d4vnzvzgp1yghbjqsyzjxg49pzw3k68v-pg-gvm-22.6.19 \
  /nix/store/fzmddjjm99wvffwmig4mp6ga64329wm3-suricata-8.0.7 \
  /nix/store/9l2qvn8pz0z5xr52n2cdbdcn7xf8rkng-ccache-4.14.3-man \
  /nix/store/a0x5gwqwx97rnw4nmhwhsvchdls23haw-rsyslog-8.2610.0 \
  /nix/store/hb9nkxskps8ymdkx6v8ynxsg0dp7fkvz-stdenv-linux
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1pl2gqr9wj9430s8v1kg2j3igjyl3928-pg-gvm-22.6.19 \
  /nix/store/lagv2g5ihjwcwrjrbrm8yzvmqjx0i18h-relay-0.61.0 \
  /nix/store/b7y5j3z9c4nc9d9d0ak2b38m9na70hzh-ccache-links-wrapper-4.14.3 \
  /nix/store/rkdrng33rgw3nxvh76w4r15hqp9zinhy-ccache-4.14.3-doc \
  /nix/store/539n2jna4pdxjlzalf5snsqz2688ialf-relay-0.61.0 \
  /nix/store/jangr1vpbh9mm1gglcq9wssg47gmx3wl-ccache-4.14.3 \
  /nix/store/kxjjyvzk52izf5jzyf6c6vim71hqa1d4-gvm-libs-23.16.0 \
  /nix/store/mippyzxrq96cnk3ix9asawffy5mh68vf-syslog-ng-4.12.0-man \
  /nix/store/7g0zmslrl043vcq72ri7xkyvw8mgkk0y-unbound-1.26.2 \
  /nix/store/zx5b4hpf35z8ks78h50h7il3gliadwd5-ollama-0.40.16 \
  /nix/store/ksgp3qmyk78sx1gkr5kvirpcgrz09dmp-luanti-5.18.0 \
  /nix/store/zp4mrfibvsfdpl288yi7i5k7mydcma4a-ntopng-7.0 \
  /nix/store/4l54pz95wxsfalbh4fi2lq45fyymznh1-gawkextlib-redis-unstable-2022-10-20 \
  /nix/store/0nlqrc3j71zr11nv4pnjl8m7msf8zan5-libjson-rpc-cpp-1.4.1 \
  /nix/store/maymdy3zxmcr1md318g0j12nbiyp10hy-pg-gvm-22.6.19 \
  /nix/store/c956da5p70529jwsm14arjhjv11mc6q3-alive2-21.0 \
  /nix/store/9z61mhwdbcrd2fmwqb8p49g6kifzacm8-opensmtpd-table-redis-1.0.1 \
  /nix/store/wikxa9h50vi9hm52dyfns715gslra0mk-unbound-1.26.2-lib \
  /nix/store/0mnncs6ymzfcgl02ymjcfgajl8pa8j72-luanti-5.18.0 \
  /nix/store/1b1b83j9cny32ay69sf2ssfp65k67vx4-syslog-ng-4.12.0 \
  /nix/store/wwnqmzl902981c18nzmfv2k7yzp9bkqb-ccache-4.14.3-man \
  /nix/store/4ys3xdw6mrh13ha9a424fpk7k2qi999d-gawk-with-extensions \
  /nix/store/i4nr30fvhxyy1x1wkxkncxc9i7dw3y9k-stdenv-linux \
  /nix/store/an43fxnymg7kq840b65mbppmx7p8jbl8-pg-gvm-22.6.19 \
  /nix/store/836lp0l9ab3xnbca21msvwm0sn4iaps8-redis-plus-plus-1.3.15 \
  /nix/store/lnjvi90f8axjfz62mk58j78srmn2vl71-unbound-1.26.2-man \
  /nix/store/q4xxhlq0dr0pzgj2nbkl8rpw43zslxv4-openvas-scanner-23.52.12 \
  /nix/store/7z7nfx93mni9qfy7zrm25qb1y2gzamgl-oven-media-engine-0.21.0 \
  /nix/store/cpk8wsbm84zgnvcxr08zn1bkp4jpxkrn-rsyslog-8.2610.0 \
  /nix/store/6qy31wnqmxafgr0n9dp29lhlij77rh93-hiredis-1.5.1 \
  /nix/store/mihc9qc2cgsx4ihgbx1060mbcxm4w098-pg-gvm-22.6.19 \
  /nix/store/0az55x5wcb4jdga0hgn6i59qp48q008m-webdis-0.1.25 \
  /nix/store/nhhf09a7ilfwii106vdl7hfhj4mi2m2f-pg-gvm-22.6.19 \
  /nix/store/z65yyp1lc7qadij6w0s52pr5a8g7kaqn-collectd-5.12.0 \
  /nix/store/canhdl9ijmbi002m31aiaaqlfnw8xivl-suricata-8.0.7 \
  /nix/store/qr3vi2aqlcxz88f93v2c8nxkcarqgmlm-relay-0.61.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xci1qv1bvk0xf0bqidrs7wr2innxngdw-webdis-0.1.25 \
  /nix/store/7hh35p7176dzwd1h6c01ay01f5pj5is5-ccache-links-wrapper-4.14.3 \
  /nix/store/6hicf3mlnfdy83621m5b8n0v7spw6aw8-alive2-21.0 \
  /nix/store/4k76alhza070pccwhkafdh8fshdvgld8-luanti-5.18.0 \
  /nix/store/6crj17b52kcylxngm6k9vzsgjdf1dfs6-relay-0.61.0 \
  /nix/store/i8qlix6z6cms3xsfmx65r23cm5k3vf3a-gawkextlib-redis-unstable-2022-10-20 \
  /nix/store/6m1j8dr1r2k6pif2szpwdx01il1js6pl-ccache-4.14.3 \
  /nix/store/6ivz9vjkrdwgkipb76hilnqr440gwzf8-gawk-with-extensions \
  /nix/store/qj12gb6zb25kng20q10y6cqs4f3vymhs-libjson-rpc-cpp-1.4.1 \
  /nix/store/c20ps5hxk8d79qjcnjp7r2wczw4f0jyv-relay-0.61.0 \
  /nix/store/11snnk6lrg4fnlvrvcnn2j2glby5ky5i-ccache-4.14.3-doc \
  /nix/store/s4ac21hsvjknqc5dlwgnn13bxbnmfimi-relay-0.61.0 \
  /nix/store/g0xrsqkqbsac0254zal0xrvbmlhsmdkk-redis-plus-plus-1.3.15 \
  /nix/store/k6pnjk120ji2n6k0r8v2la5dix6lc055-ccache-4.14.3-man \
  /nix/store/27cm9fscljjcnwvy3rg879bz0pdgxq88-stdenv-darwin \
  /nix/store/kj48b37i2j0qy68mdgag72ma2v7rhb1n-hiredis-1.5.1 \
  /nix/store/z5qi3dqz5kmr9p2154xv416d8d9j1yxd-luanti-5.18.0
```
---
### `x86_64-linux`

  :white_check_mark: 31 packages built:

- alive2
- ccache
- ccacheWrapper
- ccacheStdenv
- gawkextlib.redis
- gawk-with-extensions
- hiredis
- libjson-rpc-cpp
- gvm-libs
- luanti-server
- ntopng
- ollama-vulkan
- opensmtpd-table-redis
- openvas-scanner
- collectd
- php83Extensions.relay
- php84Extensions.relay
- phpExtensions.relay (php85Extensions.relay)
- postgresql15Packages.pg-gvm
- postgresql16Packages.pg-gvm
- postgresql17Packages.pg-gvm
- luanti
- postgresql19Packages.pg-gvm
- postgresqlPackages.pg-gvm (postgresql18Packages.pg-gvm)
- redis-plus-plus
- suricata
- rsyslog
- unbound-full
- webdis
- oven-media-engine
- syslogng

---
### `aarch64-linux`

  :white_check_mark: 31 packages built:

- alive2
- ccache
- ccacheWrapper
- ccacheStdenv
- gawkextlib.redis
- gawk-with-extensions
- hiredis
- libjson-rpc-cpp
- gvm-libs
- luanti-server
- ntopng
- ollama-vulkan
- opensmtpd-table-redis
- openvas-scanner
- collectd
- php83Extensions.relay
- php84Extensions.relay
- phpExtensions.relay (php85Extensions.relay)
- postgresql15Packages.pg-gvm
- postgresql16Packages.pg-gvm
- postgresql17Packages.pg-gvm
- postgresqlPackages.pg-gvm (postgresql18Packages.pg-gvm)
- postgresql19Packages.pg-gvm
- redis-plus-plus
- rsyslog
- suricata
- oven-media-engine
- unbound-full
- webdis
- luanti
- syslogng

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 15 packages built:

- alive2
- ccache
- ccacheStdenv
- ccacheWrapper
- gawk-with-extensions
- gawkextlib.redis
- hiredis
- libjson-rpc-cpp
- luanti
- luanti-server
- php83Extensions.relay
- php84Extensions.relay
- phpExtensions.relay (php85Extensions.relay)
- redis-plus-plus
- webdis
