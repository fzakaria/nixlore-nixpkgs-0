From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mscp: 0.2.2 -> 0.2.4
Date: Mon, 05 Oct 2026 11:36:40 +0000
Message-ID: <570478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570478
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs: https://github.com/upa/mscp/releases/tag/v0.2.3, https://github.com/upa/mscp/releases/tag/v0.2.4

v0.2.3 bumps the vendored libssh to 0.11.2, so `postPatch` now applies `patch/libssh-0.11.2.patch` instead of the old 0.10.6 one, and fixes copying to a remote destination path ending in `/`. v0.2.4 fixes password authentication.

The package had no maintainer; I'm adding myself (first commit adds me to maintainer-list.nix).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Disclosure: drafted with assistance from Claude Code (model: claude-opus-5-5). I built and ran the package myself, and I'm accountable for the claims in this PR.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570478
base-commit: 1741e0232b36f6e4a14154a7d19c2a0dbbac9d33
