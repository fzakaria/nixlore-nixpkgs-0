From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] dms-shell: rename to dux-shell, 1.6.3 -> 2.0.0
Date: Wed, 21 Oct 2026 06:48:40 +0000
Message-ID: <576705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576705
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renames all of the DankMaterialShell suite to Dux suite, let me know if you think there is a better title for this PR because I didn't know what to put it.

I added a module for `dux-calendar` as well since autostart with session was not working, I believe this was discussed in the PR which created the package, but I think this would get it on par with the rest of the Dux Suite modules.

Changelog:

- https://duxlabs.dev/blog/v2-0-release
- https://github.com/duxlabs-dev/dux-shell/releases/tag/v2.0.0
- https://github.com/duxlabs-dev/dux-gop/releases/tag/v2.0.0
- https://github.com/duxlabs-dev/dux-calendar/releases/tag/v2.0.0
- https://github.com/duxlabs-dev/dux-greeter/releases/tag/v2.0.0
- https://github.com/duxlabs-dev/dux-search/releases/tag/v2.0.0

Related: https://github.com/NixOS/nixpkgs/pull/576721

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576705
base-commit: 184342bddcfe7136465dc940bae0fecf2a3f5c4d
