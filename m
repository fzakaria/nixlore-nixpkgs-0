From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_mozillavpn:_2.35.0_=E2=86=92_2.36.0?=
Date: Sat, 25 Apr 2026 21:25:45 +0000
Message-ID: <513478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513478
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade the Mozilla VPN client from 2.35.0 to 2.36.0.

- https://github.com/mozilla-mobile/mozilla-vpn-client/releases/tag/v2.36.0
- https://github.com/mozilla-mobile/mozilla-vpn-client/compare/v2.35.0...v2.36.0

Fixes this build error:
```
/build/source/src/translations/i18nstrings.cpp: In constructor 'I18nStrings::I18nStrings(QObject*)':
/build/source/src/translations/i18nstrings.cpp:25:67: error: 'QQmlPropertyMap::QQmlPropertyMap(QObject*)' is deprecated: Use create() or the protected two-argument con
structor instead. [-Werror=deprecated-declarations]
   25 | I18nStrings::I18nStrings(QObject* parent) : QQmlPropertyMap(parent) {
      |                                                                   ^
In file included from /nix/store/lwa1k7ni8d4ljj44mzzlagk4qnngrsr8-qtdeclarative-6.11.0/include/QtQml/QQmlPropertyMap:1,
                 from /build/source/build/src/translations/generated/i18nstrings.h:10,
                 from /build/source/src/translations/i18nstrings.cpp:5:
/nix/store/lwa1k7ni8d4ljj44mzzlagk4qnngrsr8-qtdeclarative-6.11.0/include/QtQml/qqmlpropertymap.h:28:14: note: declared here
   28 |     explicit QQmlPropertyMap(QObject *parent = nullptr);
      |              ^~~~~~~~~~~~~~~
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513478
base-commit: 5d7c257e33b2c95bb4660fac58124acb5f99eb13
