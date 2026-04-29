From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cfitsio: 4.6.3 -> 4.6.4
Date: Wed, 29 Apr 2026 19:11:10 +0000
Message-ID: <514819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514819
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Removes upstreamed patch `cfitsio-pc-cmake.patch`
- Removes `doc` output as PDFs are no longer in release archive

[Changelog](https://heasarc.gsfc.nasa.gov/FTP/software/fitsio/c/docs/changes.txt):
```
  - This release includes patches to security vulnerabilities.  We 
    strongly encourage this upgrade, particularly for those running 
    CFITSIO in web accessible applications.
    
    Our thanks to A. Denkiewicz, J.B. Ferreira, S.A. Vives, 
    Otis0408 and K.B. de Pouqueville for their help with this. 

  - Input files iter_image.fits and vari.fits added for use in 
    iter_image and iter_var example programs. (R. Mathar)
    New configure/build options --enable-iterprogs for 'configure', 
    and -DITERPROGS=ON for CMAKE.

  - Absolute paths for installation directories now supported in 
    CMAKE builds.

  - Bug fixes for edge cases involving lossless compression of int-type
    images, and for float-types that cannot undergo lossy compression. 
    (M. Becker)

  - Bug fix for case of switching between HDUs of lossless and quantized
    compression.  (J. Bosch)

  - Bug fix for applying histogram binning to image extensions.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/514819
base-commit: b24161b08752a7421342321694bbb5a031387d82
