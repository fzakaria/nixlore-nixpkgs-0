From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wrangler_1: mark as vulnerable; wrangler: 4.59.3 -> 4.60.0
Date: Thu, 22 Jan 2026 13:33:40 +0000
Message-ID: <482678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482678
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/482399
Motivation: [CVE-2026-0933](https://nvd.nist.gov/vuln/detail/CVE-2026-0933)

Changes:
- **wrangler_1: mark as vulnerable** Users know it's a vulnerable package fixes CVE-2026-0933. Might be best to consider in another pr to remove wrangler_1 from unstable (26.05).
- **wrangler: 4.59.3 -> 4.60.0** Updates the package.
    - [Compare Changes](https://github.com/cloudflare/workers-sdk/compare/wrangler@4.59.3...wrangler@4.60.0)
    - [Release](https://github.com/cloudflare/workers-sdk/releases/tag/wrangler%404.60.0)

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
[CVE]: https://nvd.nist.gov/vuln/detail/CVE-2026-0933

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482678
base-commit: c172259256fa23195b55f7c96f3490562fd0593e
