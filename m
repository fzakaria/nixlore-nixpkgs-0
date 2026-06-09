From: "W1Z44RD" <W1Z44RD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] unbound: 1.25.0 -> 1.25.1
Date: Tue, 09 Jun 2026 00:29:24 +0000
Message-ID: <529715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529715
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CVE-2026-33278: possible remote code execution during DNSSEC validation
- CVE-2026-42960: possible cache poisoning attack while following delegation
- CVE-2026-42944: heap overflow and crash with multiple nsid/cookie/padding EDNS options
- CVE-2026-42959: crash during DNSSEC validation of malicious content
- CVE-2026-32792: packet of death with DNSCrypt
- CVE-2026-40622: ghost domain name variant
- CVE-2026-41292: parsing a long list of incoming EDNS options degrades performance
- CVE-2026-42534: jostle logic bypass degrades resolution performance
- CVE-2026-42923: degradation of service with unbounded NSEC3 hash calculations
- CVE-2026-44390: unbounded name compression causes degradation of service
- CVE-2026-44608: use after free and crash in RPZ code

  Upstream release: https://github.com/NLnetLabs/unbound/releases/tag/release-1.25.1

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/529715
base-commit: eaada0586b38c1525b52740b9253513d72ba35f7
