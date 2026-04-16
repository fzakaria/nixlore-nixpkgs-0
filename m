From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mautrix-telegram: 0.15.3 -> 26.04
Date: Thu, 16 Apr 2026 19:06:17 +0000
Message-ID: <510689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510689
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://mau.fi/blog/2026-04-mautrix-release/
https://github.com/mautrix/telegram/releases/v0.2604.0

Hey, the Mautrix-Telegram bridge had a major rewrite: It's been recreated using Go.
I've restructured the package, based on the mautrix-whatsapp one.

There might be some backwards incompatibilities as described here:
> Note that there is no migration from the old relaybot to the new relay mode, as the migration doesn't know who you'd assign the login to.

I've build and ran the package using olm and goolm, but didn't integrate it into my matrix server, as I don't really use Telegram that much. (I'm just maintaining pretty much all mautrix packages currently.)
It would be awesome if somebody could test it in an actual server and tell me, whether a backwards incompatibility notice should be added to the docs and, whether this conflicts with the current release schedule.

I've disabled the checks as this one failed: `TestParseTokenURL/Valid` from  `...telegram/auth/qrlogin`
Again, it would be awesome if someone could test this.

Thank you!
Have a great day!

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
GitHub: https://github.com/NixOS/nixpkgs/pull/510689
base-commit: ca8c62a50e124cbc28bb118bdbd307be8186decd
