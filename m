From: "monscodex" <monscodex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zellij-unwrapped: Failed to launch .desktop file
Date: Thu, 19 Nov 2026 13:40:56 +0000
Message-ID: <590469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590469
X-GitHub-Login: monscodex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Cannot open the zellij terminal using the `zellij terminal` command. With the error:
```
failed to create a windowing event loop

Caused by:
    os error at /build/zellij-unwrapped-0.46.0-vendor/source-registry-0/winit-0.30.13/src/platform_impl/linux/mod.rs:788: Failed to load one of xlib's shared libraries
```

### Steps to reproduce

After opening `zellij` for the first time, and asking to install the `.desktop` file, the `.desktop` file cannot be lauchend. Alternatively, running the `zellij terminal` command.

### Minimal reproducer

```nix

```

### Expected behaviour

Should open .desktop file. Should run `zellij terminal` and open a terminal window.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

these 15 paths will be fetched (106.1 MiB download, 333.6 MiB unpacked):
  /nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46
  /nix/store/syx2hsmmsjh9ihpc66n6rxs87n6664dn-binutils-2.46-lib
  /nix/store/vpk4jmp902lmp1jgv9k9265hvybh8b1p-binutils-wrapper-2.46
  /nix/store/iah6p6pamsk3c2cx7jjh691g8k07zili-expand-response-params
  /nix/store/rp1zq1p0rjfdg99rb2cfs14871y6cqaj-gcc-16.2.0
  /nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0
  /nix/store/53wag47axb3bjnwn0imzksh4c9w3mgx7-glibc-2.44-57-bin
  /nix/store/2f69qaci676cq5kr8svry3gbf6i6iqzi-glibc-2.44-57-dev
  /nix/store/x4n20j5hd4y4f6a0lhqikyzypqf4lk7q-gmp-6.3.0
  /nix/store/pn3ma5bspp28g36xk3grcr02zm30lf35-isl-0.20
  /nix/store/bcxjqlilnadv2viv17zk47lz3900dc75-libmpc-1.4.1
  /nix/store/p1aci5ysxkc3zh02ydh11fwqpaqsq3c4-linux-headers-7.3
  /nix/store/qfhbm2s6dzsx3f296kkbmvjfzrpmlylf-mpfr-4.2.2
  /nix/store/gcjkhv4m08di6pg5gnmw1dyxwwiv64s0-nix-info
  /nix/store/z2wyfgcxn7brfklv373fz0l9k8b5pwsg-stdenv-linux
copying path '/nix/store/gcjkhv4m08di6pg5gnmw1dyxwwiv64s0-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/iah6p6pamsk3c2cx7jjh691g8k07zili-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/53wag47axb3bjnwn0imzksh4c9w3mgx7-glibc-2.44-57-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/x4n20j5hd4y4f6a0lhqikyzypqf4lk7q-gmp-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/p1aci5ysxkc3zh02ydh11fwqpaqsq3c4-linux-headers-7.3' from 'https://cache.nixos.org'...
copying path '/nix/store/syx2hsmmsjh9ihpc66n6rxs87n6664dn-binutils-2.46-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/2f69qaci676cq5kr8svry3gbf6i6iqzi-glibc-2.44-57-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qfhbm2s6dzsx3f296kkbmvjfzrpmlylf-mpfr-4.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/pn3ma5bspp28g36xk3grcr02zm30lf35-isl-0.20' from 'https://cache.nixos.org'...
copying path '/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46' from 'https://cache.nixos.org'...
copying path '/nix/store/bcxjqlilnadv2viv17zk47lz3900dc75-libmpc-1.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vpk4jmp902lmp1jgv9k9265hvybh8b1p-binutils-wrapper-2.46' from 'https://cache.nixos.org'...
copying path '/nix/store/rp1zq1p0rjfdg99rb2cfs14871y6cqaj-gcc-16.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/z2wyfgcxn7brfklv373fz0l9k8b5pwsg-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.62-1.qubes.fc41.x86_64, Fedora Linux, 44 (Forty Four), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/a6s2ncg9lm9vpyvcw559p4a04gcwwh7f-nixpkgs/nixpkgs`


### Notify maintainers

@therealansh @0x4A6F @wahjava @matthiasbeyer @ryan4yin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590469
