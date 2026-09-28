From: "foundationkitty" <foundationkitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dusklight: 1.4.1 -> 2.0.2
Date: Mon, 28 Sep 2026 23:07:19 +0000
Message-ID: <568047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568047
X-GitHub-Login: foundationkitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

bump package from 1.4.1 to 2.0.2

upstream changelog: https://github.com/TwilitRealm/dusklight/releases/tag/v2.0.2

changes needed for 2.0:

- Add `borealis` submodule
- Bump aurora
- Dawn prebuilt moved
- RmlUi now comes from fork
- Add new vendored sources: miniz,  PicoSHA2
- Add `zlib` and `libpng` to `buildInputs`, drop `libjpeg_turbo`
- Drop `tracy` from `buildInputs`
- Version is now set via `BOREALIS_APP_DESCRIBE`
- Rename `FETCHCONTENT_SOURCE_DIR_JSON` to `FETCHCONTENT_SOURCE_DIR_NLOHMANN_JSON`
- Drop `DUSK_ENABLE_SENTRY_NATIVE`
- Set `BOREALIS_HTTP_BACKEND=none` so the update checker is disabled
- Set `DUSK_ENABLE_CODE_MODS=OFF`, bundled mods (randomizer, cosmetics) are not included for now.
- include `nlohmann/json.hpp` first in `src/dusk/imgui/ImGuiStateShare.cpp`. will not compile otherwise.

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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/568047
base-commit: 81a3b1f4c056faee32dd1a52c66ee28515779aab
