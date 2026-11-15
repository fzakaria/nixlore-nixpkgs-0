From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.rtw88: install module through modules_install
Date: Sun, 15 Nov 2026 06:57:49 +0000
Message-ID: <588490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588490
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── kernel
                └── drivers
                    └── net
                        └── wireless
                            └── realtek
                                └── rtw88
                                    ├── rtw_8703b.ko.xz
                                    ├── rtw_8723cs.ko.xz
                                    ├── rtw_8723de.ko.xz
                                    ├── rtw_8723d.ko.xz
                                    ├── rtw_8723ds.ko.xz
                                    ├── rtw_8723du.ko.xz
                                    ├── rtw_8723x.ko.xz
                                    ├── rtw_8812ae.ko.xz
                                    ├── rtw_8812a.ko.xz
                                    ├── rtw_8812au.ko.xz
                                    ├── rtw_8814ae.ko.xz
                                    ├── rtw_8814a.ko.xz
                                    ├── rtw_8814au.ko.xz
                                    ├── rtw_8821ae.ko.xz
                                    ├── rtw_8821a.ko.xz
                                    ├── rtw_8821au.ko.xz
                                    ├── rtw_8821ce.ko.xz
                                    ├── rtw_8821c.ko.xz
                                    ├── rtw_8821cs.ko.xz
                                    ├── rtw_8821cu.ko.xz
                                    ├── rtw_8822be.ko.xz
                                    ├── rtw_8822b.ko.xz
                                    ├── rtw_8822bs.ko.xz
                                    ├── rtw_8822bu.ko.xz
                                    ├── rtw_8822ce.ko.xz
                                    ├── rtw_8822c.ko.xz
                                    ├── rtw_8822cs.ko.xz
                                    ├── rtw_8822cu.ko.xz
                                    ├── rtw_88xxa.ko.xz
                                    ├── rtw_core.ko.xz
                                    ├── rtw_pci.ko.xz
                                    ├── rtw_sdio.ko.xz
                                    └── rtw_usb.ko.xz

10 directories, 33 files
```
```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── kernel
                └── drivers
                    └── net
                        └── wireless
                            └── realtek
                                └── rtw88
                                    ├── rtw_8703b.ko.cer
                                    ├── rtw_8703b.ko.xz
                                    ├── rtw_8723cs.ko.cer
                                    ├── rtw_8723cs.ko.xz
                                    ├── rtw_8723de.ko.cer
                                    ├── rtw_8723de.ko.xz
                                    ├── rtw_8723d.ko.cer
                                    ├── rtw_8723d.ko.xz
                                    ├── rtw_8723ds.ko.cer
                                    ├── rtw_8723ds.ko.xz
                                    ├── rtw_8723du.ko.cer
                                    ├── rtw_8723du.ko.xz
                                    ├── rtw_8723x.ko.cer
                                    ├── rtw_8723x.ko.xz
                                    ├── rtw_8812ae.ko.cer
                                    ├── rtw_8812ae.ko.xz
                                    ├── rtw_8812a.ko.cer
                                    ├── rtw_8812a.ko.xz
                                    ├── rtw_8812au.ko.cer
                                    ├── rtw_8812au.ko.xz
                                    ├── rtw_8814ae.ko.cer
                                    ├── rtw_8814ae.ko.xz
                                    ├── rtw_8814a.ko.cer
                                    ├── rtw_8814a.ko.xz
                                    ├── rtw_8814au.ko.cer
                                    ├── rtw_8814au.ko.xz
                                    ├── rtw_8821ae.ko.cer
                                    ├── rtw_8821ae.ko.xz
                                    ├── rtw_8821a.ko.cer
                                    ├── rtw_8821a.ko.xz
                                    ├── rtw_8821au.ko.cer
                                    ├── rtw_8821au.ko.xz
                                    ├── rtw_8821ce.ko.cer
                                    ├── rtw_8821ce.ko.xz
                                    ├── rtw_8821c.ko.cer
                                    ├── rtw_8821c.ko.xz
                                    ├── rtw_8821cs.ko.cer
                                    ├── rtw_8821cs.ko.xz
                                    ├── rtw_8821cu.ko.cer
                                    ├── rtw_8821cu.ko.xz
                                    ├── rtw_8822be.ko.cer
                                    ├── rtw_8822be.ko.xz
                                    ├── rtw_8822b.ko.cer
                                    ├── rtw_8822b.ko.xz
                                    ├── rtw_8822bs.ko.cer
                                    ├── rtw_8822bs.ko.xz
                                    ├── rtw_8822bu.ko.cer
                                    ├── rtw_8822bu.ko.xz
                                    ├── rtw_8822ce.ko.cer
                                    ├── rtw_8822ce.ko.xz
                                    ├── rtw_8822c.ko.cer
                                    ├── rtw_8822c.ko.xz
                                    ├── rtw_8822cs.ko.cer
                                    ├── rtw_8822cs.ko.xz
                                    ├── rtw_8822cu.ko.cer
                                    ├── rtw_8822cu.ko.xz
                                    ├── rtw_88xxa.ko.cer
                                    ├── rtw_88xxa.ko.xz
                                    ├── rtw_core.ko.cer
                                    ├── rtw_core.ko.xz
                                    ├── rtw_pci.ko.cer
                                    ├── rtw_pci.ko.xz
                                    ├── rtw_sdio.ko.cer
                                    ├── rtw_sdio.ko.xz
                                    ├── rtw_usb.ko.cer
                                    └── rtw_usb.ko.xz

10 directories, 66 files
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588490
base-commit: 0b85cab7ca28e0b8b3ed9870611ed746925455ed
