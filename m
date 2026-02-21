From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] cinny-unwrapped: 4.10.3 -> 4.10.5, cinny-desktop: 4.10.2 -> 4.10.5
Date: Sat, 21 Feb 2026 12:02:00 +0000
Message-ID: <492738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492738
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update `cinny-desktop` to 4.10.5
- Update `cinny` to 4.10.5 (cherry-picked from https://github.com/NixOS/nixpkgs/pull/493320)
- ~~Update `cinny-desktop` to fix the build after https://github.com/NixOS/nixpkgs/pull/491027 is landed.~~
- Add a comment to remind contributors to update `cinny-desktop` when bumping `cinny-unwrapped`.
- Prevent r-ryantm from generating updates as `cinny-unwrapped` and `cinny-desktop` need to be updated together.
- Add myself to maintainers of `cinny-unwrapped` and `cinny-desktop`.

cc @25huizengek1

see also https://github.com/NixOS/nixpkgs/pull/491027#issuecomment-3938677311

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/492738
base-commit: f841dfb5b36cfc2f8f4e5194baf102127ce2a8c6
