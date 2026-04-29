From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] limine: sync list of licenses with upstream
Date: Wed, 29 Apr 2026 16:21:40 +0000
Message-ID: <514780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514780
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch brings the list of licenses up-to-date with upstream.

[Limines license file](https://github.com/Limine-Bootloader/Limine/blob/2e65d673e9460cb14632d03d7c9b46eb28eaf551/COPYING)
[List of 3rd party licenses in limine](https://github.com/Limine-Bootloader/Limine/blob/2e65d673e9460cb14632d03d7c9b46eb28eaf551/3RDPARTY.md)

## Things done

This is a metadata change, as such i have run `nix eval .#limine.meta` to ensure i haven't broken anything.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/514780
base-commit: e59c6a76858ff9dc6a8734f6ddff9348d6d5f2a1
