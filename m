From: "juliendiot42" <juliendiot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.cyvcf2: init at 0.34.0
Date: Mon, 07 Sep 2026 08:51:48 +0000
Message-ID: <560810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560810
X-GitHub-Login: juliendiot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cyvcf2` is a python library allowing to read VCF files (ie. genotype data) from python based on htslib cf. https://doi.org/10.1093/bioinformatics/btx057

> Is the package ready for general use?

yes

> Does the project have a clear license statement?

yes

> How realistic is it that it will be used by other people?

Hard to say, it is rather for the "geneticist niche" similar to [python3Packages.pysam](https://search.nixos.org/packages?channel=26.05&query=pysam#show=python313Packages.pysam) already in nixpkgs. GitHub reports currently [540 users](https://github.com/brentp/cyvcf2/network/dependents), and [40 contributors](https://github.com/brentp/cyvcf2/graphs/contributors) at time of writing.

> Is the software actively maintained upstream?

Yes. Last commit 3m ago, last issue update 1m ago, 47 open issues, 176 closed issues at time of writing.

> Are you willing to maintain the package?

I have no experience with C/Cython which could make the maintenance harder. But I am ok.

cc. potential reviewers:

- @unode as maintainer of python313Packages.pysam
- @mimame as maintainer of htslib
- @jbedo as maintainer of several python packages related to similar area (pyfaidx, cnvkit)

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/560810
base-commit: db6bb34c4559afdb4e05425b3c0eef34bd87765a
