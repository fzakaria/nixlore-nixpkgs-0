From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: re-add matteopacini
Date: Sun, 06 Dec 2026 10:03:43 +0000
Message-ID: <598269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598269
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts #585140. I'm back, and I'm taking my packages back on.

When I stepped down (a month ago)  I didn't think I'd have the time any more. Since then I've found a pace I can keep up, and honestly, I missed getting stuck into Nix. So this re-adds my `maintainer-list.nix` entry, my orphaned packages, and the ones I co-maintained.

### Packages adopted while I was away

- `opensupaplex` (@keenanweaver) and `shipwright` (@qubitnano): I've added myself back as a co-maintainer next to you.
- `vscode-extensions.saoudrizwan.claude-dev` and `opencommit`: left with their new maintainer. Thanks for picking them up.

AI disclosure: prepared with Claude Code (claude-opus-5-5). I reviewed the diff and the text before submitting. Only `meta.maintainers` and `maintainer-list.nix` change. Verified with `nixfmt --check` on the changed files and by evaluating `meta.maintainers` of the affected packages.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598269
base-commit: 5054a8bf7bceeefd690adb79ddc975db5bf89615
