From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: electron_44-bin
Date: Sun, 13 Sep 2026 22:23:20 +0000
Message-ID: <563022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563022
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A electron_44-bin

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345087227

### Relevant log output

```console
structuredAttrs is enabled
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
Archive:  /nix/store/16b9280ji7rvwrs9mmz4dz7l7gbsgq22-electron-v44.3.0-linux-x64.zip
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/id.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/hr.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/resources.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/ta.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/v8_context_snapshot.bin  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/version  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/da.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/it.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/el.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/tr.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/en-GB.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/lv.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/chrome_crashpad_handler  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/bn.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/et.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/sk.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/he.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/sv.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/bg.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/ja.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/chrome_100_percent.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/es.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/ar.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/LICENSE  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/nb.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/icudtl.dat  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/hu.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/fi.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/libvk_swiftshader.so  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/cs.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/chrome-sandbox  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/lt.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/de.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/ms.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/af.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/chrome_200_percent.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/sl.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/pt-PT.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/nl.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/electron  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/fa.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/es-419.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/ml.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/ro.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/zh-TW.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/hi.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/en-US.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/mr.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/pt-BR.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/gu.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/te.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/libffmpeg.so  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/kn.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/vk_swiftshader_icd.json  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/snapshot_blob.bin  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/ko.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/ca.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/ru.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/sw.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/ur.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/zh-CN.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/th.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/am.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/fr.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/resources/default_app.asar  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/sr.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/uk.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/LICENSES.chromium.html  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/pl.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/fil.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/locales/vi.pak  
  inflating: /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/libvulkan.so.1  
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0
shrinking /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/bin/electron
shrinking /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/chrome_crashpad_handler
shrinking /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/chrome-sandbox
shrinking /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/libvk_swiftshader.so
shrinking /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/electron
shrinking /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/libvulkan.so.1
shrinking /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec/electron/libffmpeg.so
checking for references to /build/ in /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0...
patching script interpreter paths in /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0
stripping (with command strip and flags -S -p) in /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/libexec /nix/store/3va22pw12xpaiza9d9k0lx9sw1d0dypy-electron-44.3.0/bin
patchelf: missing filename
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.51, NixOS, 26.11 (Zokor), 26.11.20260911.eaad089`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/jr0crp0if9q7yxisyzx7nzx53ay7p2bz-source`

### Notify maintainers

@TomaSajt @yayayayaka @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/563022
