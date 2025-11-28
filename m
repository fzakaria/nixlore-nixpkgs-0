From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cuda_compat-12.8
Date: Fri, 28 Nov 2025 11:40:06 +0000
Message-ID: <465920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465920
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Steps to reproduce

after switch 25.05->25.11
```
unpacking source archive /nix/store/yls438743fh1nih0yx3j03vqs9fzhxgx-cuda_nvcc-linux-x86_64-12.8.93-archive.tar.xz
variable $src or $srcs should point to the source
error: builder for '/nix/store/lpvqdy34d4i4d2x3p0zzzisbfda4l8mw-cuda12.8-cuda_compat-12.8.39468522.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/8vlfds54w7k62zqp73jks06jymf91m4x-auto-add-cuda-compat-runpath-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y8gg3jk7c7y8h616k5d79rjgyki4xpib-cuda12.8-cuda_cudart-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s9fiyxcdc8iqahs9knrggqfas5zk8h27-hwloc-2.12.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lqv1ch77rr9hrjrfl67v1biqz2c2in7f-onetbb-2022.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s275n8g10mlm2mb7p368w72sj9v6hxhk-libblake3-1.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2k87b9qf9glgbbczrn7w75fhyl6gr3c8-nix-util-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kx8jxzbsqj1afickh7nkjz960pgvmv0m-nix-2.31.2.drv' failed to build
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
unpacking source archive /nix/store/yls438743fh1nih0yx3j03vqs9fzhxgx-cuda_nvcc-linux-x86_64-12.8.93-archive.tar.xz
variable $src or $srcs should point to the source
error: builder for '/nix/store/lpvqdy34d4i4d2x3p0zzzisbfda4l8mw-cuda12.8-cuda_compat-12.8.39468522.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/8vlfds54w7k62zqp73jks06jymf91m4x-auto-add-cuda-compat-runpath-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y8gg3jk7c7y8h616k5d79rjgyki4xpib-cuda12.8-cuda_cudart-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s9fiyxcdc8iqahs9knrggqfas5zk8h27-hwloc-2.12.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lqv1ch77rr9hrjrfl67v1biqz2c2in7f-onetbb-2022.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s275n8g10mlm2mb7p368w72sj9v6hxhk-libblake3-1.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2k87b9qf9glgbbczrn7w75fhyl6gr3c8-nix-util-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kx8jxzbsqj1afickh7nkjz960pgvmv0m-nix-2.31.2.drv' failed to build
```

### Additional context

_No response_

### System metadata

this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/niqdd7rqnk92r6kmvnmhnvz0r60x10jc-nix-info
copying path '/nix/store/niqdd7rqnk92r6kmvnmhnvz0r60x10jc-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.05 (Warbler), 25.05.813095.1c8ba8d3f763`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/zb2m9jgzcqsncf940nhncflx2874rc2j-nixos-25.11/nixos`


### Notify maintainers

@NixOS/cuda-maintainers 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465920
