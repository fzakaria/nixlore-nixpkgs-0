From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] octoprint: 1.11.8 -> 2.0.1
Date: Wed, 18 Nov 2026 17:18:44 +0000
Message-ID: <590004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590004
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/OctoPrint/OctoPrint/releases#release-2.0.1
Diff: https://github.com/OctoPrint/OctoPrint/compare/1.11.8...2.0.1

Fixes the following CVEs:
[GitHub Security Advisory](https://github.com/OctoPrint/OctoPrint/security/advisories/GHSA-f929-hp32-jfhr) or [CVE-2026-123363](https://nvd.nist.gov/vuln/detail/CVE-2026-123363).

[GitHub Security Advisory](https://github.com/OctoPrint/OctoPrint/security/advisories/GHSA-7rc7-c3pf-w87r) or [CVE-2026-123360](https://nvd.nist.gov/vuln/detail/CVE-2026-123360).

[GitHub Security Advisory](https://github.com/OctoPrint/OctoPrint/security/advisories/GHSA-5m55-48wq-2q7j) or [CVE-2026-123361](https://nvd.nist.gov/vuln/detail/CVE-2026-123361).

[GitHub Security Advisory](https://github.com/OctoPrint/OctoPrint/security/advisories/GHSA-xc7c-h7w8-rjr5) or [CVE-2026-123362](https://nvd.nist.gov/vuln/detail/CVE-2026-123362).

[GitHub Security Advisory](https://github.com/OctoPrint/OctoPrint/security/advisories/GHSA-vxmx-jh52-9qgx) or [CVE-2026-123365](https://nvd.nist.gov/vuln/detail/CVE-2026-123365).

[GitHub Security Advisory](https://github.com/OctoPrint/OctoPrint/security/advisories/GHSA-3p4f-gf68-qcr7) or [CVE-2026-123366](https://nvd.nist.gov/vuln/detail/CVE-2026-123366).

Breaking changes

- This release of OctoPrint requires Python 3.9+. Python 3.7 & 3.8, still supported by OctoPrint 1.11.x, are no longer supported. [Please also see this FAQ entry on OctoPrint's Python version requirements](https://community.octoprint.org/t/61076).
- A ton of long deprecated methods and endpoints have finally been removed in this release. This should mostly affect third party plugins & the odd client. A [migration guide](https://docs.octoprint.org/en/dev/plugins/migration_2_0_0.html) is provided containing a full list of the removals and behaviour changes done, and the necessary steps for plugins to stay compatible.
- Calling octoprint without a subcommand -- as deprecated for close to a decade now -- is no longer supported. Use octoprint serve to run the server. See octoprint --help for built-in documentation.
    The subscribe command on the push API/websocket no longer supports regular expressions as its logs or messages parameters, but only a basic search term (foo), prefix (foo*) or suffix (*foo) as well as True or False as before.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590004
base-commit: b8179605a147853f07dff32582fa737a37904b55
