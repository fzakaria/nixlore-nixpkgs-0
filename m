From: "uwu-420" <uwu-420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] collabora-online: 25.04.9-4 -> 25.04.12-4
Date: Mon, 03 Aug 2026 13:09:46 +0000
Message-ID: <548817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548817
X-GitHub-Login: uwu-420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `collabora-online` to upstream's latest 25.04 source tag. This includes fixes for [CVE-2026-48164](https://github.com/CollaboraOnline/online/security/advisories/GHSA-wgmm-q3ch-64jj) and [CVE-2026-46499](https://github.com/CollaboraOnline/online/security/advisories/GHSA-27j2-3cqv-cc5q).

Switches the source and update script to upstream's read-only GitHub mirror after source development moved to Gerrit.

A Nextcloud WOPI document open, edit, save, and download flow passes with `collabora-online` 25.04.12-4 and `libreoffice-collabora` 25.04.9-4. The latter remains upstream's latest standalone 25.04 engine tag.

The 26.04 line moves the document engine into the server monorepo and needs a separate `master` update. Keeping this change on 25.04 allows the security update to be backported to NixOS 26.05.

Release notes: https://www.collaboraonline.com/collabora-online-25-04-release-notes/

Source comparison: https://github.com/CollaboraOnline/online.mirror/compare/cp-25.04.9-4...cp-25.04.12-4

Assisted-by: OpenAI Codex (GPT-5)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/548817
base-commit: a9066b6d60ef94a2f6c3c7f30c73883180bc76f0
