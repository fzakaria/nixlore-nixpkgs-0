From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] rimsort: 1.0.76 -> 1.14.1, remove weirdrock from maintainers
Date: Fri, 05 Jun 2026 10:12:31 +0000
Message-ID: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates RimSort to the latest release. Lots of nice changes (tags!). I had to update one of the patches. All seems to work well, but there are features I do not use, so I cannot say for sure that everything is working properly. I also added myself as a maintainer to help with updating the package. Hope that is OK with you, @weirdrock.

Upon request, weirdrock has been removed from the maintainers' lists for rimsort and its dependencies.

Fixes version formatting for `steamworkspy` as well.

Changelog:
- https://github.com/RimSort/RimSort/releases/tag/v1.1.0
- https://github.com/RimSort/RimSort/releases/tag/v1.1.1
- https://github.com/RimSort/RimSort/releases/tag/v1.1.2
- https://github.com/RimSort/RimSort/releases/tag/v1.2.0
- https://github.com/RimSort/RimSort/releases/tag/v1.2.1
- https://github.com/RimSort/RimSort/releases/tag/v1.2.2
- https://github.com/RimSort/RimSort/releases/tag/v1.3.0
- https://github.com/RimSort/RimSort/releases/tag/v1.4.0
- https://github.com/RimSort/RimSort/releases/tag/v1.4.1
- https://github.com/RimSort/RimSort/releases/tag/v1.4.2
- https://github.com/RimSort/RimSort/releases/tag/v1.5.0
- https://github.com/RimSort/RimSort/releases/tag/v1.6.0
- https://github.com/RimSort/RimSort/releases/tag/v1.6.1
- https://github.com/RimSort/RimSort/releases/tag/v1.7.0
- https://github.com/RimSort/RimSort/releases/tag/v1.7.1
- https://github.com/RimSort/RimSort/releases/tag/v1.7.2
- https://github.com/RimSort/RimSort/releases/tag/v1.7.3
- https://github.com/RimSort/RimSort/releases/tag/v1.8.0
- https://github.com/RimSort/RimSort/releases/tag/v1.9.0
- https://github.com/RimSort/RimSort/releases/tag/v1.10.0
- https://github.com/RimSort/RimSort/releases/tag/v1.10.1
- https://github.com/RimSort/RimSort/releases/tag/v1.10.2
- https://github.com/RimSort/RimSort/releases/tag/v1.11.0
- https://github.com/RimSort/RimSort/releases/tag/v1.11.1
- https://github.com/RimSort/RimSort/releases/tag/v1.12.0
- https://github.com/RimSort/RimSort/releases/tag/v1.13.0
- https://github.com/RimSort/RimSort/releases/tag/v1.13.1
- https://github.com/RimSort/RimSort/releases/tag/v1.13.2
- https://github.com/RimSort/RimSort/releases/tag/v1.14.0
- https://github.com/RimSort/RimSort/releases/tag/v1.14.1

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/528328
base-commit: 5f42af5c6f16fc98b55e0fd9f74414dcc7f4c627
