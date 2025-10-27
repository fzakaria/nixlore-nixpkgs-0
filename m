From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: artyFX
Date: Mon, 27 Oct 2025 16:47:17 +0000
Message-ID: <456244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456244
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build artyFX

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310364560

### Relevant log output
```console
error: Cannot build '/nix/store/34h571ixx2r969s1m3b2cr4vkbjkqbz9-artyFX-1.3.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/z06sfzn5cd8n1zlnwkbv2i97fms914bw-artyFX-1.3.1
       Last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/sd2wn531b4x9fwjamx6wa7606zbwy48v-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/z06sfzn5cd8n1zlnwkbv2i97fms914bw-artyFX-1.3.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/z06sfzn5cd8n1zlnwkbv2i97fms914bw-artyFX-1.3.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/z06sfzn5cd8n1zlnwkbv2i97fms914bw-artyFX-1.3.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/z06sfzn5cd8n1zlnwkbv2i97fms914bw-artyFX-1.3.1/share/doc/artyfx -DCMAKE_INSTALL_INFODIR=/nix/store/z06sfzn5cd8n1zlnwkbv2i97fms914bw-artyFX-1.3.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/z06sfzn5cd8n1zlnwkbv2i97fms914bw-artyFX-1.3.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/z06sfzn5cd8n1zlnwkbv2i97fms914bw-artyFX-1.3.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/z06sfzn5cd8n1zlnwkbv2i97fms914bw-artyFX-1.3.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/z06sfzn5cd8n1zlnwkbv2i97fms914bw-artyFX-1.3.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/z06sfzn5cd8n1zlnwkbv2i97fms914bw-artyFX-1.3.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/z06sfzn5cd8n1zlnwkbv2i97fms914bw-artyFX-1.3.1
       > CMake Error at CMakeLists.txt:2 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/34h571ixx2r969s1m3b2cr4vkbjkqbz9-artyFX-1.3.1.drv
copying path '/nix/store/kj7d78x9il4ma0853b0lpn1dnmzh4b4a-alsa-lib-1.2.14' from 'https://cache.nixos.org'...
copying path '/nix/store/fqx20vkgv4mgkm2mwxijagc8dq78645z-ffmpeg-headless-7.1.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/yizg5hwijn2vfw2vqnnw11i52jmvsw9y-libbpf-1.6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/kyvcsyqfsgk5ad1h8wd8187ikcps0f0b-rocksdb-7.9.2' from 'https://cache.nixos.org'...
copying path '/nix/store/fdajz498ag1i6yzny138lsidmxiqqy58-qtsvg-5.15.17-dev' from 'https://cache.nixos.org'...
building '/nix/store/s2call8hb405z3kapk6jpnizsyahsfwz-nvidia-open-6.12.53-570.153.02.drv'...
building '/nix/store/dqkyksd3ypplhsjq5pgj2dgz73vkjv8q-pyodide-0.28.2.tar.bz2.drv'...
error: Cannot build '/nix/store/62p5179bciymaxmfx24a3xnna5x21v9a-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3wrlrj38ar7psmy85qqvsm6szn5s64la-system-path
error: Cannot build '/nix/store/rz2vdap15d2mj9vsyqwa4zxafri2znm1-nixos-system-bestosprec-25.11.20251019.5e2a59a.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0rrbhr0zaajayzk9fdnyrlqjy4xf9z3q-nixos-system-bestosprec-25.11.20251019.5e2a59a
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."bestosprec".config.system.build.toplevel' --show-trace --no-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

Flake from 5e2a59a5b1a82f89f2c7e598302a9cacebb72a67

### Notify maintainers

@magnetophon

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456244
