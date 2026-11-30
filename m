From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] crimson-pro: 0-unstable-2022-08-30 -> 0-unstable-2026-10-08
Date: Mon, 30 Nov 2026 14:36:06 +0000
Message-ID: <595590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595590
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the font to latest upstream and, more importantly, prevents the junk upstream keeps under `old/` from being installed.

Before this patch:
```
❱ nix build --file . crimson-pro && tree result/
result/
└── share
    └── fonts
        ├── opentype
        │   ├── CrimsonPro-BlackItalic.otf
        │   ├── CrimsonPro-Black.otf
        │   ├── CrimsonPro-BoldItalic.otf
        │   ├── CrimsonPro-Bold.otf
        │   ├── CrimsonPro-ExtraBoldItalic.otf
        │   ├── CrimsonPro-ExtraBold.otf
        │   ├── CrimsonPro-ExtraLightItalic.otf
        │   ├── CrimsonPro-ExtraLight.otf
        │   ├── CrimsonPro-Italic.otf
        │   ├── CrimsonPro-LightItalic.otf
        │   ├── CrimsonPro-Light.otf
        │   ├── CrimsonPro-MediumItalic.otf
        │   ├── CrimsonPro-Medium.otf
        │   ├── CrimsonPro-Regular.otf
        │   ├── CrimsonPro-SemiBoldItalic.otf
        │   └── CrimsonPro-SemiBold.otf
        └── truetype
            ├── Alegreya-BlackItalic.ttf
            ├── Alegreya-Black.ttf
            ├── Alegreya-BoldItalic.ttf
            ├── Alegreya-Bold.ttf
            ├── Alegreya-ExtraBoldItalic.ttf
            ├── Alegreya-ExtraBold.ttf
            ├── Alegreya-Italic.ttf
            ├── Alegreya-MediumItalic.ttf
            ├── Alegreya-Medium.ttf
            ├── Alegreya-Regular.ttf
            ├── CormorantGaramond-BoldItalic.ttf
            ├── CormorantGaramond-Bold.ttf
            ├── CormorantGaramond-Italic.ttf
            ├── CormorantGaramond-LightItalic.ttf
            ├── CormorantGaramond-Light.ttf
            ├── CormorantGaramond-MediumItalic.ttf
            ├── CormorantGaramond-Medium.ttf
            ├── CormorantGaramond-Regular.ttf
            ├── CormorantGaramond-SemiBoldItalic.ttf
            ├── CormorantGaramond-SemiBold.ttf
            ├── CrimsonPro-BlackItalic.ttf
            ├── CrimsonPro-Black.ttf
            ├── CrimsonPro-BoldItalic.ttf
            ├── CrimsonPro-Bold.ttf
            ├── CrimsonPro-ExtraBoldItalic.ttf
            ├── CrimsonPro-ExtraBold.ttf
            ├── CrimsonPro-ExtraLightItalic.ttf
            ├── CrimsonPro-ExtraLight.ttf
            ├── CrimsonPro-Italic.ttf
            ├── CrimsonPro-Italic[wght].ttf
            ├── CrimsonPro-LightItalic.ttf
            ├── CrimsonPro-Light.ttf
            ├── CrimsonPro-MediumItalic.ttf
            ├── CrimsonPro-Medium.ttf
            ├── CrimsonPro-Regular.ttf
            ├── CrimsonPro-SemiBoldItalic.ttf
            ├── CrimsonPro-SemiBold.ttf
            ├── CrimsonPro[wght].ttf
            ├── EBGaramond-BoldItalic.ttf
            ├── EBGaramond-Bold.ttf
            ├── EBGaramond-ExtraBoldItalic.ttf
            ├── EBGaramond-ExtraBold.ttf
            ├── EBGaramond-Italic.ttf
            ├── EBGaramond-MediumItalic.ttf
            ├── EBGaramond-Medium.ttf
            ├── EBGaramond-Regular.ttf
            ├── EBGaramond-SemiBoldItalic.ttf
            ├── EBGaramond-SemiBold.ttf
            ├── Neuton-Bold.ttf
            ├── Neuton-ExtraBold.ttf
            ├── Neuton-ExtraLight.ttf
            ├── Neuton-Italic.ttf
            ├── Neuton-Light.ttf
            ├── Neuton-Regular.ttf
            ├── Spectral-BoldItalic.ttf
            ├── Spectral-Bold.ttf
            ├── Spectral-ExtraBoldItalic.ttf
            ├── Spectral-ExtraBold.ttf
            ├── Spectral-ExtraLightItalic.ttf
            ├── Spectral-ExtraLight.ttf
            ├── Spectral-Italic.ttf
            ├── Spectral-LightItalic.ttf
            ├── Spectral-Light.ttf
            ├── Spectral-MediumItalic.ttf
            ├── Spectral-Medium.ttf
            ├── Spectral-Regular.ttf
            ├── Spectral-SemiBoldItalic.ttf
            └── Spectral-SemiBold.ttf
```
After it:
```
❱ nix build --file . crimson-pro && tree result/
result/
└── share
    └── fonts
        ├── opentype
        │   ├── CrimsonPro-BlackItalic.otf
        │   ├── CrimsonPro-Black.otf
        │   ├── CrimsonPro-BoldItalic.otf
        │   ├── CrimsonPro-Bold.otf
        │   ├── CrimsonPro-ExtraBoldItalic.otf
        │   ├── CrimsonPro-ExtraBold.otf
        │   ├── CrimsonPro-ExtraLightItalic.otf
        │   ├── CrimsonPro-ExtraLight.otf
        │   ├── CrimsonPro-Italic.otf
        │   ├── CrimsonPro-LightItalic.otf
        │   ├── CrimsonPro-Light.otf
        │   ├── CrimsonPro-MediumItalic.otf
        │   ├── CrimsonPro-Medium.otf
        │   ├── CrimsonPro-Regular.otf
        │   ├── CrimsonPro-SemiBoldItalic.otf
        │   └── CrimsonPro-SemiBold.otf
        └── truetype
            ├── CrimsonPro-BlackItalic.ttf
            ├── CrimsonPro-Black.ttf
            ├── CrimsonPro-BoldItalic.ttf
            ├── CrimsonPro-Bold.ttf
            ├── CrimsonPro-ExtraBoldItalic.ttf
            ├── CrimsonPro-ExtraBold.ttf
            ├── CrimsonPro-ExtraLightItalic.ttf
            ├── CrimsonPro-ExtraLight.ttf
            ├── CrimsonPro-Italic.ttf
            ├── CrimsonPro-Italic[wght].ttf
            ├── CrimsonPro-LightItalic.ttf
            ├── CrimsonPro-Light.ttf
            ├── CrimsonPro-MediumItalic.ttf
            ├── CrimsonPro-Medium.ttf
            ├── CrimsonPro-Regular.ttf
            ├── CrimsonPro-SemiBoldItalic.ttf
            ├── CrimsonPro-SemiBold.ttf
            └── CrimsonPro[wght].ttf
```
The extra fonts taken from `old/` can cause conflicts with other packages (eg. Alegreya), so I'd say this should be backported.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/595590
base-commit: 4fc18e48a9129879a601e4f7c467110254db2bd0
