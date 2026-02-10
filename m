From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] postgresql: minor version updates
Date: Tue, 10 Feb 2026 09:37:07 +0000
Message-ID: <489018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489018
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest set of minor version updates.

Fixes a bunch of (still unpublished) CVEs:
- CVE-2026-2003
- CVE-2026-2004
- CVE-2026-2005
- CVE-2026-2006
- CVE-2026-2007

Release Notes about the CVEs: https://github.com/postgres/postgres/commit/30d2603f5c340133ca03e098fcaa9c242843d5e1

Diff for the CVEs: https://github.com/postgres/postgres/compare/5944beb7398d76f746c9bb32dbca41bd05419925...30d2603f5c340133ca03e098fcaa9c242843d5e1

Full Release Notes:
- https://github.com/postgres/postgres/blob/REL_18_STABLE/doc/src/sgml/release-18.sgml
- https://github.com/postgres/postgres/blob/REL_17_STABLE/doc/src/sgml/release-17.sgml
- https://github.com/postgres/postgres/blob/REL_16_STABLE/doc/src/sgml/release-16.sgml
- https://github.com/postgres/postgres/blob/REL_15_STABLE/doc/src/sgml/release-15.sgml
- https://github.com/postgres/postgres/blob/REL_14_STABLE/doc/src/sgml/release-14.sgml

`libpq` will be updated in a [separate PR](https://github.com/NixOS/nixpkgs/pull/489023) to staging. None of the CVEs apply to that, AFAICS.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/489018
base-commit: 0dc9e6ebbc14c478916680a08316e5ebc9027990
