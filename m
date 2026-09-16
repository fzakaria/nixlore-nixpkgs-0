From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] steampipe: 2.4.6 -> 2.4.7
Date: Wed, 16 Sep 2026 14:25:39 +0000
Message-ID: <563924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563924
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

steampipe: 2.4.6 -> 2.4.7
Diff: https://github.com/turbot/steampipe/compare/v2.4.6...v2.4.7
Changelog: https://github.com/turbot/steampipe/blob/v2.4.7/CHANGELOG.md

[Upstream](https://github.com/turbot/steampipe/blob/v2.4.7/CHANGELOG.md) bump some go dependencies, which includes fixes for the following CVEs:

[GHSA-xmrv-pmrh-hhx2](https://github.com/advisories/GHSA-xmrv-pmrh-hhx2)
[CVE-2026-25680](https://github.com/advisories/GHSA-5cv4-jp36-h3mw)
[CVE-2026-71557](https://github.com/advisories/GHSA-qgq7-7hm3-q39j)
[CVE-2026-71556](https://nvd.nist.gov/vuln/detail/cve-2026-71556)
[CVE-2026-56854](https://github.com/advisories/GHSA-gjhq-gjfw-99mq)
[CVE-2026-84445](https://github.com/advisories/GHSA-2v4p-qf9q-27wj)
[CVE-2026-53495](https://github.com/advisories/GHSA-7jxh-36q5-gcqv)

## Things done

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563924
base-commit: 1963bf72d70d32d1a0244ce6e80e314c217b5058
