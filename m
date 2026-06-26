From: "bpmct" <bpmct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] coder: add bpmct, developmentcats, phorcys420 to maintainers
Date: Fri, 26 Jun 2026 16:03:25 +0000
Message-ID: <535719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535719
X-GitHub-Login: bpmct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Coder team (`@bpmct`, `@DevelopmentCats`, `@phorcys420`) as maintainers of the `coder` package so we can keep it current and act on `@r-ryantm` update PRs (e.g. the long-open #483203). `@ghuntley` is intentionally left in place here; their removal is being handled separately to follow the inactive-maintainer process in `maintainers/README.md`.

Metadata-only change, no rebuilds. The new `maintainer-list.nix` entries are added in a separate commit per the commit conventions.

cc @DevelopmentCats @phorcys420 to acknowledge being added as maintainers.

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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Notes:
- `nixfmt` (v1.3.1) `--check` passes on both changed files.
- `maintainer-list.nix` entries are alphabetically sorted; `github`/`githubId` pairs verified against the GitHub API.

---

**Automation/AI disclosure:** This PR was prepared by Coder Agents (Anthropic Claude). The contribution was reviewed by the responsible, accountable human, @bpmct (Ben Potter). Each commit carries an `Assisted-by:` trailer per the automation/AI policy.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/535719
base-commit: 120f498f12a6f29a6e91c1781fa92f5de991cdea
