From: "mossyguy" <mossyguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fancy-cat: 0.4.0 -> 0.6.0
Date: Mon, 29 Jun 2026 16:23:16 +0000
Message-ID: <536716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536716
X-GitHub-Login: mossyguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped `fancy-cat` from version 0.4.0 to 0.6.0 and removed the broken flag.

- Bumped zig version to 0.15.2 to follow upstream.
- Removed the build.zig.zon.nix in favor of a custom fetcher
- **Note:** This implementation uses a manual FOD instead of the standard build.zig.zon.nix ([ziglang/zig#20976](https://github.com/ziglang/zig/issues/20976))

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/536716
base-commit: 7c191cfee4f4a84589cf1a72ccb2f24a7b743214
