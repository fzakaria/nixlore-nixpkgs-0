From: "JohnSmith-dink" <JohnSmith-dink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] kaltsit-cursors: init at 1.0.0
Date: Mon, 26 Oct 2026 04:56:43 +0000
Message-ID: <579084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579084
X-GitHub-Login: JohnSmith-dink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [kaltsit-cursors](https://github.com/JohnSmith-dink/kaltsit-cursors), an animated Kal'tsit Xcursor theme for Linux. The package converts the original Windows ANI resources with the upstream Python tools and Pillow, then installs 17 animated cursor roles and 68 aliases at 24, 32, 48, 64 and 96 pixels under `share/icons/Kaltsit`.

The new conversion and packaging code is MIT licensed. The original artwork has a specific permission grant for this non-commercial Linux adaptation and its nixpkgs submission, with attribution and a source link. Upstream `LICENSE` and `CREDITS.md` record that permission; `LICENSE-MIT` covers the code. The package conservatively marks the artwork `unfree`, without claiming a general free redistribution license.

Validation completed on x86_64-linux with sandboxing enabled:

- Published upstream commit `7ef139a6210fd8eb03d0296b624d71eaa3120589` and built the package using its actual `fetchFromGitHub` download, without a local source override.
- Verified the downloaded source NAR hash: `sha256-SzFWd9ZWsw5QpLSyg0FvliRMJlQix2sC8yawdrkJts8=`.
- All 28 upstream unit and integration tests passed, including loading the generated cursors through native libXcursor and checking their image data, hotspots and animation delays. The native test was enabled explicitly with `XCURSOR_TEST_LIBRARY` and was not skipped.
- `nixfmt --check`, `git diff --check`, and `lib/tests/maintainers.nix` validation passed.

The pinned upstream source is published and its remote fetch and build are verified. No `nixpkgs-review`, NixOS VM test, or interactive desktop-use test is claimed here.

AI assistance: the package changes, commits, validation work and this PR description were prepared with Codex (GPT-6). The commits include `Assisted-by: Codex (GPT-6)` trailers. The contributor has checked the original artwork, the author's permission and the project identity. Full self-review of the packaging changes remains pending. This PR is intentionally a draft under the policy's draft exception and will remain a draft until that review is complete.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579084
base-commit: 798aaac784d014c976739203b271138ed7f6822b
