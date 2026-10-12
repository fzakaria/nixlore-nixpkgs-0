From: "Ronll" <Ronll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tmuxPlugins.prefix-highlight: unstable-2021-03-30 -> 0-unstable-2025-03-01
Date: Mon, 12 Oct 2026 21:55:43 +0000
Message-ID: <573399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573399
X-GitHub-Login: Ronll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `tmuxPlugins.prefix-highlight` from the 2021 snapshot (15acc61) to upstream HEAD (06cbb4e, 2025-03-01). Upstream has no tags, so the version follows the `0-unstable-YYYY-MM-DD` convention.

Upstream changes since the pinned commit (https://github.com/tmux-plugins/tmux-prefix-highlight/compare/15acc61...06cbb4e):
- Fix: interpolate all interpolation strings (#38)
- Add `#{prefix_highlight}` support in `status-format[0]` / `status-format[1]` (#40)
- README "call for maintainers"

No breaking changes expected; existing `status-left`/`status-right` usage is unchanged.

Verification: the new source hash was obtained with `nix flake prefetch github:tmux-plugins/tmux-prefix-highlight/06cbb4e…` and matches the fixed-output `fetchFromGitHub` path. I could not complete a local build in my environment (sandbox limitation), so I'm relying on CI for the build.

AI disclosure (per the Automation/AI policy): this change, commit message and PR description were prepared with an AI assistant (Grok Bot), disclosed via the `Assisted-by:` trailer. Opened as a draft until I've reviewed and tested it myself.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573399
base-commit: f81b67acf1499b19e4d01ad3f349f38213e2b8b7
