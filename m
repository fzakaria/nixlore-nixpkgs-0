From: "tincotema" <tincotema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.{pytango,zapf,quango,pluto}: init
Date: Fri, 31 Jul 2026 06:34:43 +0000
Message-ID: <547650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547650
X-GitHub-Login: tincotema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Adding New Packages
## Packages
### PyTango
Python binding to [Tango C++](https://gitlab.com/tango-controls/cpptango)
https://gitlab.com/tango-controls/pytango

### Zapf
Python client library for the MLZ PILS PLC interface specification
The source code is hosted on a publicly accessible Gerrit instance
at the Forschungs-Neutronenquelle Heinz Maier-Leibnitz (FRM II)
https://forge.frm2.tum.de/review/plugins/gitiles/mlz/pils/zapf

### Pluto
MLZ PLC debug tool
The source code is hosted on a publicly accessible Gerrit instance
at the Forschungs-Neutronenquelle Heinz Maier-Leibnitz (FRM II)
https://forge.frm2.tum.de/review/plugins/gitiles/mlz/pils/pluto

### Quango
Nice generic user interface for Tango devices
The source code is hosted on a publicly accessible Gerrit instance
at the Forschungs-Neutronenquelle Heinz Maier-Leibnitz (FRM II)
https://forge.frm2.tum.de/review/plugins/gitiles/frm2/tango/apps/quango

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/547650
base-commit: 85f62611fa3f3eacbcfe3bc7a6d6518b443ca442
