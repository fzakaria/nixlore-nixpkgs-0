From: "dinga92" <dinga92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fsl-avwutils: init at 2209.6
Date: Tue, 14 Apr 2026 19:39:07 +0000
Message-ID: <510067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510067
X-GitHub-Login: dinga92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

fsl-base: init at 2604.1
fsl-armawrap: init at 0.7.0
fsl-utils: init at 2412.6
fsl-znzlib: init at 2511.3
fsl-cprob: init at 2111.0
fsl-newnifti: init at 5.0.0
fsl-miscmaths: init at 2412.6
fsl-newimage: init at 2601.0
fsl-avwutils: init at 2209.6

Add FSL image analysis tools: fsl-avwutils and dependencies. Those are core FSL image utilities used to manipulate clinical imaging data, either by users directly or as a part of other FSL tools. All other packages are non-user facing libraries that avwutils depends on.

FSL uses a custom non-free license (free to use and redistribute for non-commercial purposes): https://fsl.fmrib.ox.ac.uk/fsl/docs/license.html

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/510067
base-commit: c408d50fc119a61726752aa192a04edbac4f01ad
