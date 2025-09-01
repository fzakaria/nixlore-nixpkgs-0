From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: localstack
Date: Mon, 01 Sep 2025 06:08:15 +0000
Message-ID: <439080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439080
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix shell github:nixos/nixpkgs/37ff64b7108517f8b6ba5705ee5085eac636a249#localstack`

```
       > Checking runtime dependencies for localstack_ext-4.7.0-py3-none-any.whl
       >   - pyjwt not installed
```

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/rh8pkkmwsq2bvqrjl4d2wf3qfrvl24x5-python3.13-localstack-ext-4.7.0.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'localstack/pro/core/utils/container/plugins.py'
       > adding 'localstack/pro/core/utils/container/registry_strategies.py.enc'
       > adding 'localstack/pro/core/utils/libvirt/__init__.py'
       > adding 'localstack/pro/core/utils/libvirt/configuration.py.enc'
       > adding 'localstack/pro/core/utils/libvirt/constants.py.enc'
       > adding 'localstack/pro/core/utils/libvirt/core.py.enc'
       > adding 'localstack/pro/core/utils/libvirt/models.py.enc'
       > adding 'localstack_ext-4.7.0.dist-info/METADATA'
       > adding 'localstack_ext-4.7.0.dist-info/WHEEL'
       > adding 'localstack_ext-4.7.0.dist-info/entry_points.txt'
       > adding 'localstack_ext-4.7.0.dist-info/plux.json'
       > adding 'localstack_ext-4.7.0.dist-info/top_level.txt'
       > adding 'localstack_ext-4.7.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built localstack_ext-4.7.0-py3-none-any.whl
       > Finished creating a wheel...
       > /build/localstack_ext-4.7.0/dist /build/localstack_ext-4.7.0
       > Unpacking to: unpacked/localstack_ext-4.7.0...OK
       > Repacking wheel as ./localstack_ext-4.7.0-py3-none-any.whl...OK
       > /build/localstack_ext-4.7.0
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for localstack_ext-4.7.0-py3-none-any.whl
       >   - pyjwt not installed
       For full logs, run:
         nix log /nix/store/rh8pkkmwsq2bvqrjl4d2wf3qfrvl24x5-python3.13-localstack-ext-4.7.0.drv
error: 1 dependencies of derivation '/nix/store/vkaam3n5aw2gsxx5rnpw9wsg24mfllm8-localstack-4.6.0.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.05 (Warbler), 25.05.20250811.ddae11e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/jc20fn62lhbsjmhji3pjji3dq7n73m3k-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/439080
