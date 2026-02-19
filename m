From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rocmPackages.hipblaslt
Date: Thu, 19 Feb 2026 13:45:30 +0000
Message-ID: <492098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492098
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix-build -A pkgsRocm.firefox

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/321902794

### Relevant log output

```console
582 |         hipGraphLaunch(graph_exec, stream);
      |         ^~~~~~~~~~~~~~ ~~~~~~~~~~~~~~~~~~
1 warning generated when compiling for gfx1151.
Job completed: /build/client_sequence-gfx1151-ddc32d.o
/build/source/projects/hipblaslt/clients/bench/src/client_sequence.cpp:582:9: warning: ignoring return value of function declared with 'nodiscard' attribute [-Wunused-result]
  582 |         hipGraphLaunch(graph_exec, stream);
      |         ^~~~~~~~~~~~~~ ~~~~~~~~~~~~~~~~~~
1 warning generated when compiling for gfx1200.
Job completed: /build/client_sequence-gfx1200-b4eb9d.o
/build/source/projects/hipblaslt/clients/bench/src/client_sequence.cpp:582:9: warning: ignoring return value of function declared with 'nodiscard' attribute [-Wunused-result]
  582 |         hipGraphLaunch(graph_exec, stream);
      |         ^~~~~~~~~~~~~~ ~~~~~~~~~~~~~~~~~~
1 warning generated when compiling for gfx1201.
Job completed: /build/client_sequence-gfx1201-a8fedc.o
/build/source/projects/hipblaslt/clients/bench/src/client_sequence.cpp:582:9: warning: ignoring return value of function declared with 'nodiscard' attribute [-Wunused-result]
  582 |         hipGraphLaunch(graph_exec, stream);
      |         ^~~~~~~~~~~~~~ ~~~~~~~~~~~~~~~~~~
1 warning generated when compiling for gfx908.
Job completed: /build/client_sequence-gfx908-f4cb75.o
/build/source/projects/hipblaslt/clients/bench/src/client_sequence.cpp:582:9: warning: ignoring return value of function declared with 'nodiscard' attribute [-Wunused-result]
  582 |         hipGraphLaunch(graph_exec, stream);
      |         ^~~~~~~~~~~~~~ ~~~~~~~~~~~~~~~~~~
1 warning generated when compiling for gfx90a.
Job completed: /build/client_sequence-gfx90a-00227d.o
/build/source/projects/hipblaslt/clients/bench/src/client_sequence.cpp:582:9: warning: ignoring return value of function declared with 'nodiscard' attribute [-Wunused-result]
  582 |         hipGraphLaunch(graph_exec, stream);
      |         ^~~~~~~~~~~~~~ ~~~~~~~~~~~~~~~~~~
1 warning generated when compiling for gfx942.
Job completed: /build/client_sequence-gfx942-57c2bd.o
/build/source/projects/hipblaslt/clients/bench/src/client_sequence.cpp:582:9: warning: ignoring return value of function declared with 'nodiscard' attribute [-Wunused-result]
  582 |         hipGraphLaunch(graph_exec, stream);
      |         ^~~~~~~~~~~~~~ ~~~~~~~~~~~~~~~~~~
1 warning generated when compiling for host.
Job completed: clients/CMakeFiles/hipblaslt-sequence.dir/bench/src/client_sequence.cpp.o
[199/237] Building CXX object tensilelite/CMakeFiles/tensilelite-host.dir/src/msgpack/MessagePack.cpp.o
Job completed: /build/MessagePack-gfx1100-2fcc1c.o
Job completed: /build/MessagePack-gfx1101-488c59.o
Job completed: /build/MessagePack-gfx1150-1ae8a9.o
Job completed: /build/MessagePack-gfx1151-a519be.o
Job completed: /build/MessagePack-gfx1200-aa6905.o
Job completed: /build/MessagePack-gfx1201-d48180.o
Job completed: /build/MessagePack-gfx908-e7f92e.o
Job completed: /build/MessagePack-gfx90a-9786aa.o
Job completed: /build/MessagePack-gfx942-cbf33a.o
Job completed: tensilelite/CMakeFiles/tensilelite-host.dir/src/msgpack/MessagePack.cpp.o
[236/237] Creating hipblasltExtOpLibrary.dat for gfx1201
FAILED: [code=1] device-library/Tensile.stamp /build/source/projects/hipblaslt/build/device-library/Tensile.stamp 
cd /build/source/projects/hipblaslt/build/device-library && /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/bin/cmake -E env PYTHONPATH=/build/source/projects/hipblaslt/build/tensilelite/rocisa/lib:/build/source/projects/hipblaslt/tensilelite PATH=/nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/bin:/nix/store/5hqbbgdslqp84cqs1agnak0676j27bsq-python3-3.13.11-env/bin:/nix/store/a4r4w7lr9p3nkmgnqimnxjk1g656swr3-clr-7.1.1/bin:/nix/store/whh0wl97miif5c8chwc5ldxvj6khrcm4-rocminfo-7.1.1/bin:/nix/store/73my2f2ah1yh6h9f7b95cca3vfifmqng-gfortran-wrapper-15.2.0/bin:/nix/store/m0rbbdfsbkdqpr6bs621jwi21ra1br4g-binutils-wrapper-2.44/bin:/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin:/nix/store/0bdqq2z98kg2hfn3k60if6pb5fd5p10h-glibc-2.42-47-bin/bin:/nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin:/nix/store/rvp7qlpf5jqvdckjy1afjb6aha6j8dxg-pkg-config-wrapper-0.29.2/bin:/nix/store/wc7a9w61k9bqvdnksx7mfj49x55nl8i8-ninja-1.13.2/bin:/nix/store/wmr6d0zs08y513k456dndbjwsln4cppv-rocm-smi-7.1.1/bin:/nix/store/hn6qyh7khbs3ms7fsqzq3d4zk6h69p0w-libdrm-2.4.131-bin/bin:/nix/store/8p25dmhc71km8cnxk7gdfpqbr8aihx0p-zstd-1.5.7-bin/bin:/nix/store/hqjka260vqvnl1k73dwqqqhcx0yiy6c0-zstd-1.5.7/bin:/nix/store/c2p7haf4zzkbrir9zs662r68c5dmylbq-patchelf-0.15.2/bin:/nix/store/2zky6wm53kvhsbsb9kr24fq62i2wmd9d-rocm-toolchain/bin:/nix/store/q2njrr59xslnrnmpgcl197gwyqm3fqby-llvm-binutils-20.0.0-rocm/bin:/nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin:/nix/store/16wfacfgap3chf7mcjnd8dwi85dj4qqi-findutils-4.10.0/bin:/nix/store/3p87h6dn5i87i3iq9364imzbqgwvkg2p-diffutils-3.12/bin:/nix/store/ryz8kcrm2bxpccllfqlb7qldsfnqp5c2-gnused-4.9/bin:/nix/store/02vv0r262agf9j5n2y1gmbjvdf12zkl0-gnugrep-3.12/bin:/nix/store/2xq9rayckw8zq26k274xxlikn77jn60j-gawk-5.3.2/bin:/nix/store/qyg62bc2xnpwz0fa9prqxvvk00zj4g9q-gnutar-1.35/bin:/nix/store/84yyzmxs7mb8nhkvcfv9n1l9irpb6mnq-gzip-1.14/bin:/nix/store/90yw24gqmwph4xjp4mqhpx1y1gcrvqla-bzip2-1.0.8-bin/bin:/nix/store/vbah5c4rzy1q1hbqhginyxjhj8d4dj8j-gnumake-4.4.1/bin:/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin:/nix/store/wwij6563c6wbg4kzgjhng7vlhf7api19-patch-2.8/bin:/nix/store/zys6d102zp171wpwcs08g632886w2qxs-xz-5.8.2-bin/bin:/nix/store/nyy0bvgjwd98x7ih8pl6pr79qjljgsf7-file-5.45/bin -- /nix/store/5hqbbgdslqp84cqs1agnak0676j27bsq-python3-3.13.11-env/bin/python3.13 -m Tensile.TensileCreateLibrary "--architecture=gfx908;gfx90a;gfx942;gfx1100;gfx1101;gfx1150;gfx1151;gfx1200;gfx1201" --cxx-compiler=/nix/store/a4r4w7lr9p3nkmgnqimnxjk1g656swr3-clr-7.1.1/bin/amdclang++ /build/source/projects/hipblaslt/library /build/source/projects/hipblaslt/build/Tensile HIP && /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/bin/cmake -E touch /build/source/projects/hipblaslt/build/device-library/Tensile.stamp
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.0, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`


### Notify maintainers

@mschwaig @Flakebi @GZGavinZhao @LunNova

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492098
