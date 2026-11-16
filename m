From: "assembledev" <assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deltachat-desktop: 2.65.0 -> 2.69.0
Date: Mon, 16 Nov 2026 09:49:49 +0000
Message-ID: <588947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588947
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Delta Chat Desktop to [2.69.0](https://github.com/deltachat/deltachat-desktop/releases/tag/v2.69.0).

- Use Electron 44 and pnpm 11 to match upstream. pnpm 10 rejects the new lockfile's patched-dependency configuration.
- Update the pinned RPC core to 2.69.0 to match the JSON-RPC client in the upstream lockfile.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] [Package tests] at `passthru.tests`: `tests.version`.
  - [x] Evaluated the package on aarch64-linux.
  - [x] Checked formatting with `nixfmt --check` and whitespace with `git diff --check`.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588947
base-commit: be2e833c5cea8fea1cd09a57a175b0a9aa6c2e41
