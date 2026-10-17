From: "otakutyrant" <otakutyrant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] zhongdou-sans: init at 3.001
Date: Sat, 17 Oct 2026 09:01:24 +0000
Message-ID: <575190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575190
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Zhongdou Sans 3.001, a CJK punctuation font that provides centered
Simplified Chinese punctuation. The package builds the font from the tagged
upstream source and runs the upstream release validator during the install
check. Version 3.001 corrects centered comma, semicolon, and double corner
quote geometry across the variable-font masters and adds an automated
punctuation audit upstream.

This also registers `otakutyrant`, the font's author, as the package
maintainer in a separate commit.

Upstream release: https://github.com/otakutyrant/Zhongdou-Sans/releases/tag/v3.001

AI assistance disclosure: OpenAI Codex (GPT-5) was used to help prepare the
package expression, validation workflow, commit messages, and this pull
request summary. I reviewed the resulting changes and remain responsible for
the contribution. The assisted commits also contain the required
`Assisted-by:` trailers.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
    The package's install check validates the generated font's version, family,
    and identifiers; its digest also matches the formal release artifact.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/tree/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575190
base-commit: 9ce540a120ef7ba67d2978843c8f06d012a654aa
