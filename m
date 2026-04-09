From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] curl: 8.18.0 -> 8.19.0
Date: Thu, 09 Apr 2026 16:43:40 +0000
Message-ID: <508360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508360
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `curl` from `8.18.0` to `8.19.0`

This also adds `caverav` to `meta.maintainers`.

`8.19.0` fixes the curl security issues published on March 11 for `8.18.0`:
- `CVE-2026-3805` use after free in SMB connection reuse
- `CVE-2026-3784` wrong proxy connection reuse with credentials
- `CVE-2026-3783` token leak with redirect and netrc
- `CVE-2026-1965` bad reuse of HTTP Negotiate connection

References:
- Release table: https://curl.se/docs/versions.html
- `8.18.0` vulnerability summary: https://curl.se/docs/vuln-8.18.0.html
- `CVE-2026-3805`: https://curl.se/docs/CVE-2026-3805.html
- `CVE-2026-3784`: https://curl.se/docs/CVE-2026-3784.html
- `CVE-2026-3783`: https://curl.se/docs/CVE-2026-3783.html
- `CVE-2026-1965`: https://curl.se/docs/CVE-2026-1965.html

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/508360
base-commit: bffca1e7cbc2b9880f193923f759f0d683873f2e
