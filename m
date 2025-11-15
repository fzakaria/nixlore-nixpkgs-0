From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [25.05] electron-source.electron_36: remove, electron_36-bin: mark as insecure
Date: Sat, 15 Nov 2025 18:11:54 +0000
Message-ID: <461995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461995
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #458485.

Packages still using `electron_36` (and will be transitively insecure when this PR is merged):

- [ ] webcord (@huantianad @NotAShelf)
- [ ] webcord-vencord (@FlafyDev @NotAShelf)
- [x] netron (@flokli) https://github.com/NixOS/nixpkgs/pull/462578
- [ ] feishin (@onny @jlbribeiro) https://github.com/NixOS/nixpkgs/pull/464527
- [ ] lx-music-desktop (unmaintained)
- [x] bitwarden-desktop (@amarshall) https://github.com/NixOS/nixpkgs/pull/462001
- [x] joplin-desktop (@fugidev) #463211
- [x] podman-desktop (@booxter) #462053
- [ ] electron-fiddle (@andersk @TomaSajt) https://github.com/NixOS/nixpkgs/pull/464537
- [ ] appium-inspector (@NyCodeGHG) #462020
- [x] breitbandmessung (@B4dM4n) #463007
- [ ] heroic-unwrapped (@iedame)
- [x] pocket-casts (@yayayayaka) https://github.com/NixOS/nixpkgs/pull/464528
- [ ] rstudio (@ciil @cfhammill @TomaSajt) https://github.com/NixOS/nixpkgs/pull/464533
- [ ] whalebird (@Weathercold)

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/461995
base-commit: 72e437fa4664436b72f6bf47b8748cc685b2adb1
