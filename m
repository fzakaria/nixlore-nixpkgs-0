From: "SchahinRohani" <SchahinRohani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] flyctl: 0.3.172 -> 0.3.209
Date: Fri, 17 Oct 2025 20:27:22 +0000
Message-ID: <453033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453033
X-GitHub-Login: SchahinRohani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## flyctl: 0.3.172 -> 0.3.209

Update flyctl to version 0.3.209.

**Fixes #430015** - Missing build information in `flyctl version`

**Changes:**
- Add myself as maintainer
- Enable `proxyVendor` to support code generation during build (required for `go:generate` directives using external tools like `go.uber.org/mock/mockgen` and `github.com/Khan/genqlient`)
- Enable `leaveDotGit` to embed VCS information in the binary - this populates the Commit field
- Add `-buildvcs=true` to explicitly enable VCS info embedding
- Note: Commit shows as "-dirty" due to applied patches, which accurately reflects the patched build state

**Before:**
```
flyctl v0.3.172 darwin/arm64 Commit: <none> BuildDate: 1970-01-01T00:00:00Z
```
**After:**
```
flyctl v0.3.209 darwin/arm64 Commit: 9383e01c8cc7e0482b2bd81d093eb6652d92dc76-dirty BuildDate: 1970-01-01T00:00:00Z
```
**Changelog:** https://github.com/superfly/flyctl/releases/tag/v0.3.195

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/453033
base-commit: 25734098b59fabd14960cba63b89db2a77489b42
