From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bodyclose: drop
Date: Mon, 01 Jun 2026 01:51:10 +0000
Message-ID: <526572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526572
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken for an entire release cycle, needs a Go version we don't package.

Marking for backport because it's broken (and has always been broken) on the other branches too.

* Closes #501192

Failing Hydra builds:
* https://hydra.nixos.org/job/nixpkgs/unstable/bodyclose.x86_64-linux/all
* https://hydra.nixos.org/job/nixos/release-26.05/nixpkgs.bodyclose.x86_64-linux/all
* https://hydra.nixos.org/job/nixos/release-25.11/nixpkgs.bodyclose.x86_64-linux/all
* https://hydra.nixos.org/job/nixpkgs/unstable/bodyclose.aarch64-linux/all
* https://hydra.nixos.org/job/nixos/release-26.05/nixpkgs.bodyclose.aarch64-linux/all
* https://hydra.nixos.org/job/nixos/release-25.11/nixpkgs.bodyclose.aarch64-linux/all
* https://hydra.nixos.org/job/nixpkgs/unstable/bodyclose.x86_64-darwin/all
* https://hydra.nixos.org/job/nixpkgs/nixpkgs-26.05-darwin/bodyclose.x86_64-darwin/all
* https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.11-darwin/bodyclose.x86_64-darwin/all
* https://hydra.nixos.org/job/nixpkgs/unstable/bodyclose.aarch64-darwin/all
* https://hydra.nixos.org/job/nixpkgs/nixpkgs-26.05-darwin/bodyclose.aarch64-darwin/all
* https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.11-darwin/bodyclose.aarch64-darwin/all

## Things done

- [x] 0 rebuilds.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/526572
base-commit: c2a4e65eaf219d52ec3bf3a04e69a1e5631500d4
