From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] perlPackages: bulk security updates
Date: Wed, 28 Oct 2026 17:55:50 +0000
Message-ID: <580162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580162
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates perlPackages with security fixes.

  - perlPackages.DBI: 1.653 -> 1.656 (CVE-2026-88815, CVE-2026-88816, CVE-2026-108518, CVE-2026-111879)
  - perlPackages.Imager: 1.036 -> 1.040 (CVE-2026-102504, CVE-2026-102505)
  - perlPackages.ExtUtilsTypemapsDefault: 1.05 -> 1.07 (CVE-2026-107373, CVE-2026-107794)
  - perlPackages.HTTPHeadersActionPack: 0.09 -> 0.10 (CVE-2026-113877)
  - perlPackages.EmailSender: 2.600 -> 2.603 (CVE-2026-93012)
  - perlPackages.podlators: 5.01 -> 6.1.1 (CVE-2026-82560)
  - perlPackages.NetIDNEncode: 2.500 -> 2.590 (CVE-2026-74765, CVE-2026-74766, CVE-2026-87078, CVE-2026-87079, CVE-2026-87080, CVE-2026-87081, CVE-2026-87082)
  - perlPackages.Plack: 1.0053 -> 1.0057 (CVE-2026-110332, CVE-2026-110333, CVE-2026-110334, CVE-2026-110335, CVE-2026-115825)
  - perlPackages.Starman: 0.4018 -> 0.4019 (CVE-2026-115817, CVE-2026-115822, CVE-2026-115823, CVE-2026-115824)
  - perlPackages.PlackMiddlewareReverseProxy: 0.16 -> 0.17 (CVE-2026-110335)
  - perlPackages.HTTPBody: 1.23 -> 1.24_01 (CVE-2026-116131, CVE-2026-116132, CVE-2026-116133, CVE-2026-116134, CVE-2026-116135, CVE-2026-116285, CVE-2026-116531, CVE-2026-117500, CVE-2026-117501)
  - perlPackages.MIMETools: 5.509 -> 5.522 (CVE-2026-116264, CVE-2026-116265, CVE-2026-116266, CVE-2026-116267, CVE-2026-116268, CVE-2026-116269, CVE-2026-116270, CVE-2026-116271, CVE-2026-116272, CVE-2026-116273)

Dependencies:

  - perlPackages.TestTimer: init at 2.12

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580162
base-commit: 1960fe394ffbf34b703f142f4c8fe780354256e9
