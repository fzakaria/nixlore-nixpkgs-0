From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kdePackages.wacomtablet
Date: Sat, 22 Aug 2026 20:34:50 +0000
Message-ID: <555504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555504
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

install wacomtablet

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/342801441

### Relevant log output

```console
error: Cannot build '/nix/store/wrwwcbrzw6ndx5mz7q2i1cs86c5sjgzi-wacomtablet-6.7.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/az23x2kf5k9snrphsxgv805hg0abmn8j-wacomtablet-6.7.4-debug
         /nix/store/cy0n579957wd4vjp3fvd274mdcsb9698-wacomtablet-6.7.4-devtools
         /nix/store/qjpis8s2y3pk5j58n951095wypbjd61v-wacomtablet-6.7.4-dev
         /nix/store/w7c15w2c3r0144vckwn0skbbf24qyis3-wacomtablet-6.7.4
       Last 25 log lines:
       > -- Detecting C compiler ABI info
       > -- Detecting C compiler ABI info - done
       > -- Check for working C compiler: /nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/gcc - skipped
       > -- Detecting C compile features
       > -- Detecting C compile features - done
       > -- Detecting CXX compiler ABI info
       > -- Detecting CXX compiler ABI info - done
       > -- Check for working CXX compiler: /nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/g++ - skipped
       > -- Detecting CXX compile features
       > -- Detecting CXX compile features - done
       > CMake Error at CMakeLists.txt:14 (find_package):
       >   Could not find a package configuration file provided by "ECM" (requested
       >   version 6.26.0) with any of the following names:
       >
       >     ECM.cps
       >     ecm.cps
       >     ECMConfig.cmake
       >     ecm-config.cmake
       >
       >   Add the installation prefix of "ECM" to CMAKE_PREFIX_PATH or set "ECM_DIR"
       >   to a directory containing one of the above files.  If "ECM" provides a
       >   separate development package or SDK, be sure it has been installed.
       >
       > 
       > -- Configuring incomplete, errors occurred!
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11.20260819.ffb3c9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/jpnpv93s5ppfb1kbvfp8qa763vfb4fjb-source`


### Notify maintainers

@K900 @NickCao @SuperSandro2000 @FRidh @LunNova @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555504
