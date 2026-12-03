From: "Kris-Taileer" <Kris-Taileer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] unpaxer: init at 0.3.1
Date: Thu, 03 Dec 2026 22:18:09 +0000
Message-ID: <597232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597232
X-GitHub-Login: Kris-Taileer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

UNpaXer recursively extracts archives, nested files, some packed binaries, and embedded images, layer by layer
Built with Nix on x86_64-linux. The installed CLI passed 65 test scenarios
Codex helped a little to prepare the nixpkgs recipe and verify the build

UNpaXer v0.3.1 recognizes, parses, or extracts data from ZIP/ZIP64, APK, DOCX, XLSX, PPTX, EPUB, TAR (ustar, PAX, and GNU sparse), 7z, RAR4/RAR5, AR/DEB, CPIO (newc and CRC), CAB, XAR, RPM, OLE/CFB, MSI/MSP/MST, NSIS, and Inno Setup, supports gzip, zlib, DEFLATE within containers, bzip2, XZ, lzip, lzop/LZO, Snappy Framed, LZ4 Frame and Legacy, Zstandard and Zstandard Seekable, Unix compress (`.Z`), WRP1, and text-based byte dumps, handles JPEG, PNG, GIF, WebP, BMP, TIFF/BigTIFF, DNG, JPEG 2000 (JP2/J2K), JPEG XL, PSD/PSB, ICO, AVIF, and HEIF/HEIC, processes EXIF, ICC, ID3, and FLAC metadata, extracts data from WAV/RF64, AVI, Ogg, MP4/MOV/M4A, and Matroska/WebM, finds attachments in PDF and MIME/EML, parses PE/PE+, ELF, and Mach-O, including Universal binaries, unpacks some UPX-packed PE and ELF binaries, and handles ISO 9660, MBR, GPT, FAT12/16/32, exFAT, NTFS, ext2/3/4, Android Sparse, SquashFS, and U-Boot FIT images, with external decoders required for some operations

that's it ;)

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/597232
base-commit: aba4e3b655afb023e6efafca18302604de8fe583
