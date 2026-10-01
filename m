From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: filen-desktop
Date: Thu, 01 Oct 2026 15:36:23 +0000
Message-ID: <569059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569059
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

add filen-desktop to profile and rebuild

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347318984

### Relevant log output
```console
error: Cannot build '/nix/store/0r1x9yykqbiyzlfmr2k582rp9sp4hajr-filen-desktop-3.0.53.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1qvl20lr4zwa4843mfnlgc2dmd9iy9z4-filen-desktop-3.0.53
       Last 25 log lines:
       > npm error ../src/FontParser.cc:577:10: error: 'state' was not declared in this scope; did you mean 'static'?
       > npm error   577 |     if ((state & 0b001) && parseFontStyle(props)) {
       > npm error       |          ^~~~~
       > npm error       |          static
       > npm error ../src/FontParser.cc:582:10: error: 'state' was not declared in this scope; did you mean 'static'?
       > npm error   582 |     if ((state & 0b010) && parseFontVariant(props)) {
       > npm error       |          ^~~~~
       > npm error       |          static
       > npm error ../src/FontParser.cc:587:10: error: 'state' was not declared in this scope; did you mean 'static'?
       > npm error   587 |     if ((state & 0b100) && parseFontWeight(props)) {
       > npm error       |          ^~~~~
       > npm error       |          static
       > npm error make: *** [canvas.target.mk:144: Release/obj.target/canvas/src/FontParser.o] Error 1
       > npm error gyp ERR! build error
       > npm error gyp ERR! stack Error: `make` failed with exit code: 2
       > npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/xkkrna0fgx96iv6zfs1zivz48qmhyj8y-nodejs-slim-24.21.0-npm/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
       > npm error gyp ERR! System Linux 7.1.13
       > npm error gyp ERR! command "/nix/store/m0256z6rrjwmvxkbymm7a28n0nw2zll9-nodejs-slim-24.21.0/bin/node" "/nix/store/xkkrna0fgx96iv6zfs1zivz48qmhyj8y-nodejs-slim-24.21.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
       > npm error gyp ERR! cwd /build/source/node_modules/canvas
       > npm error gyp ERR! node -v v24.21.0
       > npm error gyp ERR! node-gyp -v v12.4.0
       > npm error gyp ERR! $npm_package_name canvas
       > npm error gyp ERR! $npm_package_version 3.1.0
       > npm error gyp ERR! not ok
       > npm error A complete log of this run can be found in: /build/cache/_logs/2026-10-01T15_31_23_159Z-debug-0.log
       For full logs, run:
         nix log /nix/store/0r1x9yykqbiyzlfmr2k582rp9sp4hajr-filen-desktop-3.0.53.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.13, Guix System, noversion, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.8`

### Notify maintainers

@smissingham @kashw2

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
GitHub: https://github.com/NixOS/nixpkgs/issues/569059
