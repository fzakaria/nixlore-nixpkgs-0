From: "Kirottu" <Kirottu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: stalwart-webadmin
Date: Wed, 05 Aug 2026 07:20:04 +0000
Message-ID: <549417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549417
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Try to use `stalwart-webadmin` in any way.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/340192232

### Relevant log output

```console
[parse exception: duplicate export name (at 0:23328)]
Fatal: error parsing wasm (try --debug for more info)
2026-08-04T08:53:08.392951Z ERROR error
error from build pipeline

Caused by:
    0: HTML build pipeline failed (1 errors), showing first
    1: error from asset pipeline
    2: running wasm-opt
    3: wasm-opt call to executable '/nix/store/azhmf1il8da9pps80bk2f4l6ql6bgfg7-binaryen-130/bin/wasm-opt' with args: '["--output=/build/source/target/wasm-opt/release/webadmin_bg.wasm", "-Oz", "/build/source/dist/.stage/webadmin-95b25a1732f246f_bg.wasm"]' returned a bad status: exit status: 1
2026-08-04T08:53:08.393489Z ERROR error from build pipeline
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.40, NixOS, 26.11 (Zokor), 26.11.20260727.b8364a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/iblx6js44nil576lk3fhv892rs0spys2-source`

### Notify maintainers

@happysalada @onny @oddlama @Pandapip1 @norpl @debtquity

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
GitHub: https://github.com/NixOS/nixpkgs/issues/549417
