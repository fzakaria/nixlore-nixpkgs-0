From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/30] perlPackages: bulk security updates
Date: Thu, 18 Jun 2026 15:55:56 +0000
Message-ID: <533010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533010
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR bumps a couple of perlPackages that have been updated with security patches.

- perlPackages.libwwwperl: 6.72 -> 6.83 — CVE-2026-8368
- perlPackages.Mojolicious: 9.39 -> 9.46 — CVE-2024-58135
- perlPackages.CryptCBC: 2.33 -> 3.07 — CVE-2025-2814
- perlPackages.YAMLLibYAML: 0.89 -> 0.907.0 — CVE-2025-40908
- perlPackages.PlackMiddlewareSession: 0.33 -> 0.36 — CVE-2025-40923, CVE-2013-10031
- perlPackages.ConfigIniFiles: 3.000003 -> 3.002000 — CVE-2026-11527
- perlPackages.GD: 2.78 -> 2.86 — CVE-2026-11526
- perlPackages.Starlet: 0.31 -> 0.32 — CVE-2026-40561
- perlPackages.CryptScryptKDF: 0.010 -> 0.011 — CVE-2026-8647
- perlPackages.CryptPasswdMD5: 1.42 -> 1.43 — CVE-2026-6659
- perlPackages.XMLLibXML: 2.0210 -> 2.0213 — CVE-2026-8177
- perlPackages.Sereal: 5.004 -> 5.006 — CVE-2026-8796
- perlPackages.CryptDSA: 1.17 -> 1.21 — CVE-2026-8700, CVE-2026-8704, CVE-2026-12205
- perlPackages.CryptArgon2: 0.019 -> 0.031 — CVE-2026-8463
- perlPackages.CryptPBKDF2: 0.161520 -> 0.261630 — CVE-2017-20240, CVE-2026-9638, CVE-2026-9641
- perlPackages.ProtocolHTTP2: 1.11 -> 1.13 — CVE-2026-10725
- perlPackages.NetStatsd: 0.12 -> 0.13 — CVE-2026-46739
- perlPackages.HTMLParser: 3.81 -> 3.85 — CVE-2026-8829
- perlPackages.CpanelJSONXS: 4.37 -> 4.42 — CVE-2026-9334, CVE-2026-9516

Dependencies:

- perlPackages.HTTPMessage: 6.45 -> 7.02
- perlPackages.CookieBaker: 0.11 -> 0.12
- perlPackages.ConvertPEM: init at 0.13
- perlPackages.CryptDESEDE3: init at 0.03
- perlPackages.ClassErrorHandler: init at 0.04
- perlPackages.DistBuild: init at 0.028
- perlPackages.ExtUtilsBuilderCompiler: init at 0.037
- perlPackages.ExtUtilsBuilder: init at 0.020
- perlPackages.ExtUtilsConfig: 0.008 -> 0.010
- perlPackages.ExtUtilsHelpers: 0.026 -> 0.028

Extra:

- perlPackages.IOCompress: 2.220 -> 2.221

- Built on platform:
  - [X] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/533010
base-commit: d451ff2f675dae06520a80532e2f03544d2a2890
