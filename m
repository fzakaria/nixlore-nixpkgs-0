From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] perlPackages: bulk security updates
Date: Tue, 15 Sep 2026 02:57:23 +0000
Message-ID: <563418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563418
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates perlPackages with security fixes and patches

  - perlPackages.DBI: 1.651 -> 1.653 — CVE-2026-73193, CVE-2026-73194, CVE-2026-78030
  - perlPackages.HTMLFormHandler: 0.40068 -> 0.410002 — CVE-2022-4993, CVE-2026-19872, CVE-2026-85484, CVE-2026-85485, CVE-2026-85630
  - perlPackages.NetDNS: 1.56 -> 1.57 — CVE-2026-81928
  - perlPackages.ProtocolHTTP2: 1.13 -> 1.14 — CVE-2026-16028
  - perlPackages.CatalystPluginStaticSimple: 0.37 -> 0.38 — CVE-2026-15743
  - perlPackages.HTMLFormFu: patch for CVE-2026-19873
  - perlPackages.GDSecurityImage: patch for CVE-2026-13082
  - perlPackages.Imager: 1.034 -> 1.035 — CVE-2026-73639

Dependencies:

  - perlPackages.CryptURandomMonkeyPatch: init at 0.1.4 — new runtime dependency of GD-SecurityImage

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/563418
base-commit: 0cf5486d8a9a083072854240244fd8b1197c51c1
