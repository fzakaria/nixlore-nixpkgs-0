From: "kryzar" <kryzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sage
Date: Fri, 22 May 2026 22:00:07 +0000
Message-ID: <523163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523163
X-GitHub-Login: kryzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`sage` is part of my `home.packages` in my standalone Home Manager installation. I got this bug by running `home-manager switch`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/329542211

### Relevant log output
```console
...
...
python3.13-sagelib> adding 'sagemath_standard-10.7.data/scripts/sage-version.sh'
python3.13-sagelib> adding 'sagemath_standard-10.7.dist-info/licenses/LICENSE.txt'
python3.13-sagelib> adding 'sagemath_standard-10.7.dist-info/METADATA'
python3.13-sagelib> adding 'sagemath_standard-10.7.dist-info/WHEEL'
python3.13-sagelib> adding 'sagemath_standard-10.7.dist-info/top_level.txt'
python3.13-sagelib> adding 'sagemath_standard-10.7.dist-info/RECORD'
python3.13-sagelib> removing build/bdist.linux-x86_64/wheel
python3.13-sagelib> Successfully built sagemath_standard-10.7-cp313-cp313-linux_x86_64.whl
python3.13-sagelib> Finished creating a wheel...
python3.13-sagelib> /build/sage-src-10.7/build/pkgs/sagelib/src/dist /build/sage-src-10.7/build/pkgs/sagelib/src
python3.13-sagelib> Unpacking to: unpacked/sagemath_standard-10.7...OK
python3.13-sagelib> Repacking wheel as ./sagemath_standard-10.7-cp313-cp313-linux_x86_64.whl...OK
python3.13-sagelib> /build/sage-src-10.7/build/pkgs/sagelib/src
python3.13-sagelib> Finished executing pypaBuildPhase
python3.13-sagelib> buildPhase completed in 19 minutes 43 seconds
python3.13-sagelib> Running phase: pythonRuntimeDepsCheckHook
python3.13-sagelib> Executing pythonRuntimeDepsCheck
python3.13-sagelib> Checking runtime dependencies for sagemath_standard-10.7-cp313-cp313-linux_x86_64.whl
python3.13-sagelib>   - mpmath<1.4,>=1.1.0 not satisfied by version 1.4.1
error: Cannot build '/nix/store/lbh24vqvk877nf72qqfs4vs2zssrff5p-python3.13-sagelib-10.7.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/wvsy6z4z57msyfq5s28fccv2lh14cj3p-python3.13-sagelib-10.7-dist
         /nix/store/xds9mdk032dldhbxv494d9cphjqxwxz7-python3.13-sagelib-10.7
       Last 25 log lines:
       > adding 'sagemath_standard-10.7.data/scripts/sage-run'
       > adding 'sagemath_standard-10.7.data/scripts/sage-run-cython'
       > adding 'sagemath_standard-10.7.data/scripts/sage-runtests'
       > adding 'sagemath_standard-10.7.data/scripts/sage-startuptime.py'
       > adding 'sagemath_standard-10.7.data/scripts/sage-valgrind'
       > adding 'sagemath_standard-10.7.data/scripts/sage-venv-config'
       > adding 'sagemath_standard-10.7.data/scripts/sage-version.sh'
       > adding 'sagemath_standard-10.7.dist-info/licenses/LICENSE.txt'
       > adding 'sagemath_standard-10.7.dist-info/METADATA'
       > adding 'sagemath_standard-10.7.dist-info/WHEEL'
       > adding 'sagemath_standard-10.7.dist-info/top_level.txt'
       > adding 'sagemath_standard-10.7.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built sagemath_standard-10.7-cp313-cp313-linux_x86_64.whl
       > Finished creating a wheel...
       > /build/sage-src-10.7/build/pkgs/sagelib/src/dist /build/sage-src-10.7/build/pkgs/sagelib/src
       > Unpacking to: unpacked/sagemath_standard-10.7...OK
       > Repacking wheel as ./sagemath_standard-10.7-cp313-cp313-linux_x86_64.whl...OK
       > /build/sage-src-10.7/build/pkgs/sagelib/src
       > Finished executing pypaBuildPhase
       > buildPhase completed in 19 minutes 43 seconds
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for sagemath_standard-10.7-cp313-cp313-linux_x86_64.whl
       >   - mpmath<1.4,>=1.1.0 not satisfied by version 1.4.1
       For full logs, run:
         nix log /nix/store/lbh24vqvk877nf72qqfs4vs2zssrff5p-python3.13-sagelib-10.7.drv
error: Cannot build '/nix/store/hm61bcy4mpwqrlpk6jm5v7991kcrd593-python3-3.13.13-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zx4frms5328hz8r25xnwl6xygz2q32k8-python3-3.13.13-env
error: Cannot build '/nix/store/fxjf744ljbg1x67k8m8dhwldahgyf9px-sage-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3whxzyl6d7abanbqwziw3vjqc61sy6cb-sage-env
error: Build failed due to failed dependency
error: Cannot build '/nix/store/4csys1xyrpdlf7qqq9gxfb81bjbgjgla-sage-with-env-10.7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/d4h7k1yk44lj1jw300m19m2139i9dn3a-sage-with-env-10.7
error: Build failed due to failed dependency
error: Cannot build '/nix/store/gdz3r3njxln2lbsl0mz63k9ind2i0sx7-jupyter-kernels.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/87vgss292k6y0fwib4fff53vn6lnp1g1-jupyter-kernels
error: Cannot build '/nix/store/ibywspb66ma5ias8kjs6v50847qw6qv2-sage-10.7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/iwj09p87dg1ik6vw199p7m7r51wxknrb-sage-10.7
error: Cannot build '/nix/store/06h8lg11wnk84g4hia7zi85plhxg2nwr-sage-tests-10.7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y7ykl79lbmr8hqyy7yw1zmajcrvy0kn9-sage-tests-10.7
error: Build failed due to failed dependency
error: Cannot build '/nix/store/q5rgv122pch41szdgnryadqa136qkdmy-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ppp5fijb1bklnr6d6wqa77nh84v7z8wl-home-manager-path
error: Build failed due to failed dependency
error: Cannot build '/nix/store/l15c16mb52z8pasqqsq4p5g50nqv4k69-activation-script.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dhlix1gay7qk12k6rqhzbcq1f4liss8y-activation-script
error: Cannot build '/nix/store/993vd2gl3kwiagzx80imv9ff7skxn5zi-hm_fontconfigconf.d10hmfonts.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g078gj95n2dz8r9vdmvbjagng8x3lwmv-hm_fontconfigconf.d10hmfonts.conf
error: Cannot build '/nix/store/kwiiqs8yar1hagri867fbdyngmlr6i93-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xa0b93ah680kypfq8kn7q38mkwzxw3hv-home-manager-generation
error: Build failed due to failed dependency
```
### Additional context

The "chain of cached failures" from [hydra](https://hydra.nixos.org/build/329542211) indicates a problem with building `/nix/store/xds9mdk032dldhbxv494d9cphjqxwxz7-python3.13-sagelib-10.7`, but no package is named anything close to `sagelib`. Therefore, I report the error as being for the `sage` package.

In any case, it seems the culprit is the `mpmath` version.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.32, NixOS, 26.05 (Yarara), 26.05.20260521.f83fc3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/1hb1glkkpl6vjjpfrwzmvjyvhcyqfxfk-source`
```
### Notify maintainers

@timokau @7c6f434c @collares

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
GitHub: https://github.com/NixOS/nixpkgs/issues/523163
