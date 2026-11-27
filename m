From: "MuslumYilmaz" <MuslumYilmaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] onpush-census: init at 0.1.0
Date: Fri, 27 Nov 2026 09:51:06 +0000
Message-ID: <594046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594046
X-GitHub-Login: MuslumYilmaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New package: onpush-census 0.1.0, a static OnPush readiness check for Angular workspaces (MIT, Node >= 22).

From the upstream README: "Angular 22 made OnPush the default and stamped `ChangeDetectionStrategy.Eager` on every component that had no strategy. This tool tells you which of those components would keep working if the stamp came off, which would break, and why."

- Homepage (the study the tool was built for): https://frontendatlas.com/research/angular-onpush-readiness
- Source: https://github.com/MuslumYilmaz/onpush-census (I am the upstream author.)
- `buildNpmPackage` with the repository's `package-lock.json`; no build step (`dontNpmBuild`); `__structuredAttrs = true`.
- Checked in a `nixos/nix` container on aarch64-linux: `nix-build`, `result/bin/onpush-census --help`, and a run on a one-component sample workspace.
- The first commit adds me to the maintainer list.

Disclosure (automation/AI policy): `package.nix`, the maintainer entry and this description were produced with Claude Code (Claude Fable 5.1); both commits carry the `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/594046
base-commit: 56e7decacc105f24f928cfb8447535caf51a5400
