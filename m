From: "surajklmn" <surajklmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sung: init at 0.12.0
Date: Sun, 20 Sep 2026 14:57:22 +0000
Message-ID: <565260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565260
X-GitHub-Login: surajklmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR packages [Sung](https://github.com/yappologistic/Sung), a native Material 3 music player for Linux (supporting YouTube Music, local audio, synchronized lyrics, and Material You theming).
   - Added to `pkgs/by-name/su/sung/package.nix` following RFC 140.
   - Bundles required Qt6 modules and plugins (`qtwayland`, `qtimageformats` for WebP album covers).
   - Bundles an isolated Python runtime with `ytmusicapi` and `yt-dlp`.
   - Includes automated test suite in `passthru.tests.version`.
   - Includes `passthru.updateScript = unstableGitUpdater { }`.
   - Added self to `maintainers/maintainer-list.nix`.
    
   ## Things done

   - Built on platform:
     - [x] x86_64-linux
     - [ ] aarch64-linux
     - [ ] aarch64-darwin
   - Tested, as applicable:
     - [ ] [NixOS tests] in [nixos/tests].
     - [x] [Package tests] at `passthru.tests`.
     - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
   - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
   - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
   - Nixpkgs Release Notes
     - [ ] Package update: when the change is major or breaking.
   - NixOS Release Notes
     - [ ] Module addition: when adding a new NixOS module.
     - [ ] Module update: when the change is significant.
   - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
   - [x] Follows the [automation/AI policy].

   [NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
   [Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
   [nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

   [CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
   [automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
   [lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
   [maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
   [nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
   [pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
   [pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565260
base-commit: 25600d895fb46ec61dd127b001f97c4aa23d0634
