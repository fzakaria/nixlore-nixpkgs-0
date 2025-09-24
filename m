From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: Deprecate botan2
Date: Wed, 24 Sep 2025 18:37:51 +0000
Message-ID: <445861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445861
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue proposes removing botan2, updating all dependent package to botan3 if possible, or remove unmaintained applications.

The botan2 library does not build with GCC-15 breaking when upgrading the default compiler from GCC-14.
Version 2 of botan has been end-of-life since January of 2025, as noticed in https://github.com/NixOS/nixpkgs/pull/440456#issuecomment-3288407478 and wont be updated any more, with the maintainers recommending updating to botan 3.

#446100 patches Botan2 to build with GCC-15, to minimise friction until botan2 has been fully deprecated

## Packages still depending directly on botan2 are:
- [x]  biboumi @woffs #446216
- [x] softhsm #445878
- [x] monotone @7c6f434c 
- [x] chickenPackages_5 @corngood @nagy @konst-aa (will be marked as broken together with the eventual removal of the botan2 package)

## Actually Remove Package
- [x] remove botan2 package #446190

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445861
