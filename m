From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: calibre-web
Date: Tue, 29 Jul 2025 10:43:55 +0000
Message-ID: <429317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429317
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Run `nix build nixpkgs#calibre-web`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303294016

### Relevant log output
```console
error: builder for '/nix/store/nsds5z276jpm3w61i6hl3r5p5zz5p59f-calibre-web-0.6.24.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'calibreweb/cps/translations/uk/LC_MESSAGES/messages.po'
       > adding 'calibreweb/cps/translations/vi/LC_MESSAGES/messages.mo'
       > adding 'calibreweb/cps/translations/vi/LC_MESSAGES/messages.po'
       > adding 'calibreweb/cps/translations/zh_Hans_CN/LC_MESSAGES/messages.mo'
       > adding 'calibreweb/cps/translations/zh_Hans_CN/LC_MESSAGES/messages.po'
       > adding 'calibreweb/cps/translations/zh_Hant_TW/LC_MESSAGES/messages.mo'
       > adding 'calibreweb/cps/translations/zh_Hant_TW/LC_MESSAGES/messages.po'
       > adding 'calibreweb-0.6.24.dist-info/licenses/LICENSE'
       > adding 'calibreweb-0.6.24.dist-info/METADATA'
       > adding 'calibreweb-0.6.24.dist-info/WHEEL'
       > adding 'calibreweb-0.6.24.dist-info/entry_points.txt'
       > adding 'calibreweb-0.6.24.dist-info/top_level.txt'
       > adding 'calibreweb-0.6.24.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built calibreweb-0.6.24-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/calibreweb-0.6.24...OK
       > Repacking wheel as ./calibreweb-0.6.24-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for calibreweb-0.6.24-py3-none-any.whl
       >   - unidecode<1.4.0,>=0.04.19 not satisfied by version 1.4.0
       For full logs, run:
         nix log /nix/store/nsds5z276jpm3w61i6hl3r5p5zz5p59f-calibre-web-0.6.24.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 25.11 (Xantusia), 25.11.20250725.7fd36ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.05, nixos-wsl"`
 - nixpkgs: `/nix/store/nzkmbbqv7r856kckd7v8ywz23lkmgh0w-source`

### Notify maintainers

@pborzenkov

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429317
