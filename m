From: "mhkarimi1383" <mhkarimi1383@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: locust-ui
Date: Sun, 07 Sep 2025 20:17:49 +0000
Message-ID: <441033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441033
X-GitHub-Login: mhkarimi1383
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Run `nix-shell -p python3Packages.locust`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
ERROR: fetchYarnDeps hash is out of date

The yarn.lock in src is not the same as the in /nix/store/wpnghr60kipvx6njbwgn6c99pnp20plx-offline.

To fix the issue:
1. Use `lib.fakeHash` as the fetchYarnDeps hash value
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the 'got: sha256-' value back into the fetchYarnDeps hash field

error: builder for '/nix/store/ljhl4sgcif5g3cm750qyj4b7z04zl0im-locust-ui-2.37.14.drv' failed with exit code 1;
       last 25 log lines:
       > >   version "0.1.0"
       > >   resolved "https://registry.yarnpkg.com/yocto-queue/-/yocto-queue-0.1.0.tgz#0294eb3dee05028d31ee1a5fa2c556a6aaf10a1b"
       > >   integrity sha512-rVksvsnNCdJ/ohGc6xgPwyN8eheCxsiLM8mxuE/t/mOVqJewPuO1miLpTHQiRgTKCLexL4MeAFVagts7HmNZ2Q==
       > >
       > > yoctocolors-cjs@^2.1.2:
       > >   version "2.1.2"
       > >   resolved "https://registry.yarnpkg.com/yoctocolors-cjs/-/yoctocolors-cjs-2.1.2.tgz#f4b905a840a37506813a7acaa28febe97767a242"
       > >   integrity sha512-cYVsTjKl8b+FrnidjibDWskAv7UKOfcwaVZdp/it9n1s9fU3IkgDbhdIRKCW4JDsAlECJY0ytoVPT3sK6kideA==
       > >
       > > zrender@5.6.0:
       > >   version "5.6.0"
       > >   resolved "https://registry.yarnpkg.com/zrender/-/zrender-5.6.0.tgz#01325b0bb38332dd5e87a8dbee7336cafc0f4a5b"
       > >   integrity sha512-uzgraf4njmmHAbEUxMJ8Oxg+P3fT04O+9p7gY+wJRVxo8Ge+KmYv0WJev945EH4wFuc4OY2NLXz46FZrWS9xJg==
       > >   dependencies:
       > >     tslib "2.3.0"
       >
       > ERROR: fetchYarnDeps hash is out of date
       >
       > The yarn.lock in src is not the same as the in /nix/store/wpnghr60kipvx6njbwgn6c99pnp20plx-offline.
       >
       > To fix the issue:
       > 1. Use `lib.fakeHash` as the fetchYarnDeps hash value
       > 2. Build the derivation and wait for it to fail with a hash mismatch
       > 3. Copy the 'got: sha256-' value back into the fetchYarnDeps hash field
       >
       For full logs, run:
         nix log /nix/store/ljhl4sgcif5g3cm750qyj4b7z04zl0im-locust-ui-2.37.14.drv
error: 1 dependencies of derivation '/nix/store/2dqpp00bfgj6sf0wmqkxh2wazs5l3spl-python3.13-locust-2.37.14.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5, NixOS, 25.11 (Xantusia), 25.11.20250907.d193899`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/d5ziy29pi2ik9hxqz7hgpkpchs5cdg6s-source`

### Notify maintainers

---

@jokatzke 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441033
