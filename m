From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: calibre-web
Date: Wed, 25 Mar 2026 04:26:59 +0000
Message-ID: <503251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503251
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. `nix build .#calibre-web`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/vfk1q6mbxpxif5n7b3lfs9xdhpjvff7g-calibre-web-0.6.26.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/kds2r2zgrmjm5kqr3q4gv7n1dcinwm8p-calibre-web-0.6.26
         /nix/store/wmggjxw8sfbqp9xpw4gvjr749427npjs-calibre-web-0.6.26-dist
       Last 25 log lines:
       > adding 'calibreweb/cps/translations/uk/LC_MESSAGES/messages.po'
       > adding 'calibreweb/cps/translations/vi/LC_MESSAGES/messages.mo'
       > adding 'calibreweb/cps/translations/vi/LC_MESSAGES/messages.po'
       > adding 'calibreweb/cps/translations/zh_Hans_CN/LC_MESSAGES/messages.mo'
       > adding 'calibreweb/cps/translations/zh_Hans_CN/LC_MESSAGES/messages.po'
       > adding 'calibreweb/cps/translations/zh_Hant_TW/LC_MESSAGES/messages.mo'
       > adding 'calibreweb/cps/translations/zh_Hant_TW/LC_MESSAGES/messages.po'
       > adding 'calibreweb-0.6.27b0.dist-info/licenses/LICENSE'
       > adding 'calibreweb-0.6.27b0.dist-info/METADATA'
       > adding 'calibreweb-0.6.27b0.dist-info/WHEEL'
       > adding 'calibreweb-0.6.27b0.dist-info/entry_points.txt'
       > adding 'calibreweb-0.6.27b0.dist-info/top_level.txt'
       > adding 'calibreweb-0.6.27b0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built calibreweb-0.6.27b0-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/calibreweb-0.6.27b0...OK
       > Repacking wheel as ./calibreweb-0.6.27b0-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for calibreweb-0.6.27b0-py3-none-any.whl
       >   - wand<0.7.0,>=0.4.4 not satisfied by version 0.7.0
```
### Additional context

`wand` was updated to 0.7.0 in nixpkgs a few weeks ago

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.20260302.c581273`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/gxfq7q8jr2lqzjrc3s8dpx5l2rj9h281-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/503251
