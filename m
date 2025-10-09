From: "willhansen" <willhansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bpftrace
Date: Thu, 09 Oct 2025 21:05:45 +0000
Message-ID: <450444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450444
X-GitHub-Login: willhansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build nixpkgs#bpftrace`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/59kc7fhn28g83h0npgj1amn7951c34rh-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/y8qa09x9ml5fmyxdwf8xxk2aa6m9srn3-bpftrace-0.23.5/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/y8qa09x9ml5fmyxdwf8xxk2aa6m9srn3-bpftrace-0.23.5/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/y8qa09x9ml5fmyxdwf8xxk2aa6m9srn3-bpftrace-0.23.5/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/y8qa09x9ml5fmyxdwf8xxk2aa6m9srn3-bpftrace-0.23.5/share/doc/bpftrace -DCMAKE_INSTALL_INFODIR=/nix/store/y8qa09x9ml5fmyxdwf8xxk2aa6m9srn3-bpftrace-0.23.5/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/2xzqc4r9p954319b21pa4axfaw1d4xri-bpftrace-0.23.5-man/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/y8qa09x9ml5fmyxdwf8xxk2aa6m9srn3-bpftrace-0.23.5/include -DCMAKE_INSTALL_SBINDIR=/nix/store/y8qa09x9ml5fmyxdwf8xxk2aa6m9srn3-bpftrace-0.23.5/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/y8qa09x9ml5fmyxdwf8xxk2aa6m9srn3-bpftrace-0.23.5/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/y8qa09x9ml5fmyxdwf8xxk2aa6m9srn3-bpftrace-0.23.5/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/y8qa09x9ml5fmyxdwf8xxk2aa6m9srn3-bpftrace-0.23.5 -DLIBBCC_INCLUDE_DIRS=/nix/store/bjq305xz9lg0l7h9jljbhm2psdz4g7in-bcc-0.35.0/include -DINSTALL_TOOL_DOCS=OFF -DSYSTEM_INCLUDE_PATHS=/nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found ZLIB: /nix/store/6qi8skh85ci2k9gvl27nnh3kiy32qnsz-zlib-1.3.1/lib/libz.so (found version "1.3.1")
-- Found LibBcc: /nix/store/bjq305xz9lg0l7h9jljbhm2psdz4g7in-bcc-0.35.0/lib/libbcc.so
-- Looking for bcc_usdt_foreach
-- Looking for bcc_usdt_foreach - found
-- Found LibBpf: /nix/store/6g4bg475h3xf2sq2h6h687csk24hrf7g-libbpf-1.6.2/lib/libbpf.so
-- Performing Test HAVE_LIBBPF_UPROBE_MULTI
-- Performing Test HAVE_LIBBPF_UPROBE_MULTI - Success
-- Found LibElf: /nix/store/5vlqyz0yh8rgb81m58kq3qjn6d5qabmn-elfutils-0.193/lib/libelf.so
-- Found LibCereal: /nix/store/7y36lfdi69yv65kzw4mzq7nd4gfc5s35-cereal-1.3.2/include
-- Found BISON: /nix/store/77igs2vg0qly3sp2spbimir74ryadzgn-bison-3.8.2/bin/bison (found version "3.8.2")
-- Found FLEX: /nix/store/mhdhjzyq2irrc6sipwf46cl6v2sphh8k-flex-2.6.4/bin/flex (found version "2.6.4")
-- Looking for name_to_handle_at
-- Looking for name_to_handle_at - found
-- Found LibBfd: /nix/store/q7d1acnksr3spvpbcqqh9i12mg768i5p-binutils-2.44-lib/lib/libbfd.so
-- Found LibOpcodes: /nix/store/q7d1acnksr3spvpbcqqh9i12mg768i5p-binutils-2.44-lib/lib/libopcodes.so
-- Performing Test LIBBFD_DISASM_FOUR_ARGS_SIGNATURE
-- Performing Test LIBBFD_DISASM_FOUR_ARGS_SIGNATURE - Success
-- Performing Test LIBBFD_INIT_DISASM_INFO_FOUR_ARGS_SIGNATURE
-- Performing Test LIBBFD_INIT_DISASM_INFO_FOUR_ARGS_SIGNATURE - Success
-- Please install the libpcap development package (missing: LIBPCAP_LIBRARIES LIBPCAP_INCLUDE_DIRS) 
-- Please install the libblazesym development package (missing: LIBBLAZESYM_LIBRARIES LIBBLAZESYM_INCLUDE_DIRS) 
-- Looking for sys/sdt.h
-- Looking for sys/sdt.h - not found
-- Could NOT find FFI (missing: FFI_LIBRARIES HAVE_FFI_CALL) 
-- Could NOT find LibXml2 (missing: LIBXML2_LIBRARY LIBXML2_INCLUDE_DIR) 
[31mCMake Error at CMakeLists.txt:168 (message):
  Unsupported LLVM version found via
  /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/include: 21

[0m
[31mCMake Error at CMakeLists.txt:169 (message):
  Only versions between 16 and 20 are supported

[0m
[31mCMake Error at CMakeLists.txt:170 (message):
  Specify an LLVM major version using LLVM_REQUESTED_VERSION=<major version>

[0m
-- Found LLVM 21.1.1: /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/lib/cmake/llvm
-- Could NOT find FFI (missing: FFI_LIBRARIES HAVE_FFI_CALL) 
-- Could NOT find LibXml2 (missing: LIBXML2_LIBRARY LIBXML2_INCLUDE_DIR) 
-- Please install the lldb development package (missing: LLDB_LIBRARIES LLDB_INCLUDE_DIRS) 
-- Using SYSTEM_INCLUDE_PATHS=/nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include
-- Configuring incomplete, errors occurred!
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-79-generic, Linux Mint, 22 (Wilma), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers

@rvl  @thoughtpolice @martinetd @mfrw @illustris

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450444
