From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] python3Packages.google-play-scraper: init at 1.2.7, python3Packages.shelljob: init at 0.6.3, python3Packages.apksigtool: init at 0.1.0, python3Packages.httptools: init at 5.0.0, python3Packages.libsast: init at 3.1.8, mobsf: init at 4.5.2
Date: Fri, 22 Aug 2025 17:25:10 +0000
Message-ID: <435936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mobile Security Framework (MobSF) is an automated, all-in-one mobile application (Android/iOS/Windows) pen-testing, malware analysis and security assessment framework capable of performing static and dynamic analysis.
```sh
nix -L build -f . mobsf
MOBSF_DISABLE_AUTHENTICATION=1 ./result/bin/mobsf
```
 -  [python3Packages.google-play-scraper: init at 1.2.7](https://github.com/NixOS/nixpkgs/pull/435936/changes/aa8fb9c36c28d145ee76c4bced772b43923629ce)
 -  [python3Packages.shelljob: init at 0.6.3](https://github.com/NixOS/nixpkgs/pull/435936/changes/649a2d1916b8096263982d774dfcba5d47be0b99)
 -  [python3Packages.apksigtool: init at 0.1.0](https://github.com/NixOS/nixpkgs/pull/435936/changes/4e7521d1f39825c4e25f733cab83c25f80935b9b)
 -  [python3Packages.http-tools: init at 6.0.1](https://github.com/NixOS/nixpkgs/pull/435936/changes/1be6894a0a437e21895cb3b3be1e92297629ae73)
 -  [python3Packages.libsast: init at 3.1.8](https://github.com/NixOS/nixpkgs/pull/435936/changes/c4823952019435f6a10e889fc35a19026e4178f7)
 -  [python3Packages.ip2location: init at 8.11.0](https://github.com/NixOS/nixpkgs/pull/435936/changes/e1e4efc74efb977856a7a51e515c9e39aca3f55e)
 -  [apksigcopier: migrate to buildPythonPackage](https://github.com/NixOS/nixpkgs/pull/435936/changes/1a6e9cd5701245a24006b3056a8219b8da2d9e31)
 -  [jadx: add coreutils to path for sed](https://github.com/NixOS/nixpkgs/pull/435936/changes/d9ea155aef295be45c8acce498d9028db5a64e6c)
 -  [mobsf: init at 4.5.2](https://github.com/NixOS/nixpkgs/pull/435936/changes/ab053d49307f71884ab802dd63259d871c93c027)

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/435936
base-commit: 5a3564babe8cae1a38b596a6bbf211d5aec3b883
