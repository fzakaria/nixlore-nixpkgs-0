From: "2004Limonuwu2025" <2004Limonuwu2025@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux libre fails to build
Date: Fri, 01 Aug 2025 00:59:50 +0000
Message-ID: <429993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429993
X-GitHub-Login: 2004Limonuwu2025
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

25.05

### Steps to reproduce

boot.kernelPackages = pkgs.linuxPackages_latest-libre;

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
$ sudo nixos-rebuild switch 
building Nix...
building the system configuration...
these 12 derivations will be built:
  /nix/store/0y06wrmyb8a8q6cpx8ps56vyj76v0fv7-uname.drv
  /nix/store/ggkgm5pbzxsnvsrk218si0m8181lhqay-linux-6.16-libre-src.drv
  /nix/store/5xnyhrak4ynd5c02dhfm1sng0ifcgyf8-linux-config-6.16.drv
  /nix/store/yxi4izkcl250pc6b6wc39n8130lsf2kv-installkernel.drv
  /nix/store/qxvqncdjd7gz4yzmnl5wdi877sla638a-linux-libre-6.16.drv
  /nix/store/ppb1iakgl541g5wdzi5akyh8aww69kis-xpadneo-0.9.7.drv
  /nix/store/h5if6r5x5vhyla8an8jlmczz64nivf6p-linux-libre-6.16-modules.drv
  /nix/store/vh56m31grybvmlc0ivc854cjwkpgn941-linux-libre-6.16-modules-shrunk.drv
  /nix/store/cyijh8p06qvdfcg2rg1k61gkybwi4pk3-closure-info.drv
  /nix/store/98a85l226ddwzsl1bxin1yhssnhybc5x-initrd-linux-libre-6.16.drv
  /nix/store/80y2ias414p20pspfrmhdwp89fddprdb-boot.json.drv
  /nix/store/0qzsp3dgpki23cl6cacixgfb5l4iwn1x-nixos-system-nixos-25.05.807209.1f08a4df998e.drv
these 20 paths will be fetched (369.49 MiB download, 1292.58 MiB unpacked):
  /nix/store/8gzc410d6j1jnfc4c2f0y1zz8z31y1gh-bluez-5.80-dev
  /nix/store/h9xa7z9n00mlfc4fk6slks288fvv0xwr-branches-r19812
  /nix/store/x6rsdc4s0f1j9bn1cx2h1l5fj8765ykw-clang-19.1.7
  /nix/store/4bb195ym905lzvwnbm86nxz2j625hrv4-clang-wrapper-19.1.7
  /nix/store/3gr0qipg80ln2j3wcpafxkp5k2zngrpa-compiler-rt-libc-19.1.7
  /nix/store/ipig7ch9srlwk002b3f7i9kkz6sg40zf-compiler-rt-libc-19.1.7-dev
  /nix/store/ggyf4ibnwnmfxrccii05i81rcnzi6h6n-elfutils-0.192-bin
  /nix/store/xcrcwqz6byq91bkn7d4nvm3jb91x566l-elfutils-0.192-dev
  /nix/store/ivcpfzln0yylzjfgvxbwi7lbqxfw5v8z-libffi-3.4.8
  /nix/store/k1kiwav8y4djg0ffb34g66sbjw2yb945-libmpc-1.3.1
  /nix/store/6fr8dalasgpy0bpykhjq2b9q65lb4j8y-linux-6.16.tar.xz
  /nix/store/jwsr7dfrz99j71rczbi5nxygdwb0z1v6-mpfr-4.2.2-dev
  /nix/store/vxxj6rfm0alqk6m5kys8m6i40r48a1w4-pahole-1.29
  /nix/store/d6qnb6dyhm02w4mvghak2bzlcjyqi8m5-python3-minimal-3.12.11
  /nix/store/by2gmvblyrpv564j47vai662qd11nqhi-rust-bindgen-0.71.1
  /nix/store/vipk7l5wncg7lsqasqj8l5nf2866lkzk-rust-bindgen-unwrapped-0.71.1
  /nix/store/hkcbavxamdnrh7bhd6d6cz3aqx5jj9xw-rust-lib-src
  /nix/store/63ra2xn1way2fbynqk7cr9g7ylnqhfwm-rustc-1.86.0
  /nix/store/f9zdz15l2zd408yq7a3bgrj593kpwjqx-rustc-wrapper-1.86.0
  /nix/store/1fjs12v66sk233sdv87l8zrw7yk4a59m-source
copying path '/nix/store/hkcbavxamdnrh7bhd6d6cz3aqx5jj9xw-rust-lib-src' from 'https://cache.nixos.org'...
copying path '/nix/store/1fjs12v66sk233sdv87l8zrw7yk4a59m-source' from 'https://cache.nixos.org'...
copying path '/nix/store/k1kiwav8y4djg0ffb34g66sbjw2yb945-libmpc-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jwsr7dfrz99j71rczbi5nxygdwb0z1v6-mpfr-4.2.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vxxj6rfm0alqk6m5kys8m6i40r48a1w4-pahole-1.29' from 'https://cache.nixos.org'...
building '/nix/store/yxi4izkcl250pc6b6wc39n8130lsf2kv-installkernel.drv'...
copying path '/nix/store/8gzc410d6j1jnfc4c2f0y1zz8z31y1gh-bluez-5.80-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/h9xa7z9n00mlfc4fk6slks288fvv0xwr-branches-r19812' from 'https://cache.nixos.org'...
copying path '/nix/store/x6rsdc4s0f1j9bn1cx2h1l5fj8765ykw-clang-19.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/3gr0qipg80ln2j3wcpafxkp5k2zngrpa-compiler-rt-libc-19.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/ggyf4ibnwnmfxrccii05i81rcnzi6h6n-elfutils-0.192-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ivcpfzln0yylzjfgvxbwi7lbqxfw5v8z-libffi-3.4.8' from 'https://cache.nixos.org'...
copying path '/nix/store/6fr8dalasgpy0bpykhjq2b9q65lb4j8y-linux-6.16.tar.xz' from 'https://cache.nixos.org'...
copying path '/nix/store/63ra2xn1way2fbynqk7cr9g7ylnqhfwm-rustc-1.86.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vipk7l5wncg7lsqasqj8l5nf2866lkzk-rust-bindgen-unwrapped-0.71.1' from 'https://cache.nixos.org'...
building '/nix/store/0y06wrmyb8a8q6cpx8ps56vyj76v0fv7-uname.drv'...
copying path '/nix/store/d6qnb6dyhm02w4mvghak2bzlcjyqi8m5-python3-minimal-3.12.11' from 'https://cache.nixos.org'...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Running phase: checkPhase
Running phase: installPhase
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/wwhwj4hp97f5pzj7p9z0xph6m5l4k3bp-uname
checking for references to /build/ in /nix/store/wwhwj4hp97f5pzj7p9z0xph6m5l4k3bp-uname...
patching script interpreter paths in /nix/store/wwhwj4hp97f5pzj7p9z0xph6m5l4k3bp-uname
copying path '/nix/store/xcrcwqz6byq91bkn7d4nvm3jb91x566l-elfutils-0.192-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ipig7ch9srlwk002b3f7i9kkz6sg40zf-compiler-rt-libc-19.1.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4bb195ym905lzvwnbm86nxz2j625hrv4-clang-wrapper-19.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/by2gmvblyrpv564j47vai662qd11nqhi-rust-bindgen-0.71.1' from 'https://cache.nixos.org'...
building '/nix/store/ggkgm5pbzxsnvsrk218si0m8181lhqay-linux-6.16-libre-src.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/6fr8dalasgpy0bpykhjq2b9q65lb4j8y-linux-6.16.tar.xz
source root is linux-6.16
copying path '/nix/store/f9zdz15l2zd408yq7a3bgrj593kpwjqx-rustc-wrapper-1.86.0' from 'https://cache.nixos.org'...
setting SOURCE_DATE_EPOCH to timestamp 1753651598 of file "linux-6.16/virt/lib/irqbypass.c"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
/nix/store/qjjpd1310d6qi63pdmjigykcznfi3n4y-stdenv-linux/setup: line 1763: /nix/store/h9xa7z9n00mlfc4fk6slks288fvv0xwr-branches-r19812/6.16/deblob-6.16: No such file or directory
error: builder for '/nix/store/ggkgm5pbzxsnvsrk218si0m8181lhqay-linux-6.16-libre-src.drv' failed with exit code 127
error: 1 dependencies of derivation '/nix/store/qxvqncdjd7gz4yzmnl5wdi877sla638a-linux-libre-6.16.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0qzsp3dgpki23cl6cacixgfb5l4iwn1x-nixos-system-nixos-25.05.807209.1f08a4df998e.drv' failed to build
```

### Additional context

_No response_

### System metadata

sudo nixos-rebuild switch 


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429993
