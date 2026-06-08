From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] t3code: add code-cursor runtime option
Date: Mon, 08 Jun 2026 06:47:41 +0000
Message-ID: <529406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529406
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an optional `enableCursor` runtime dependency for `t3code`, matching the existing optional agent integrations such as Claude and Codex.

When enabled, `code-cursor` is included in the runtime `PATH` used by the `t3code` wrappers, so T3 Code can find Cursor in the same way it can find other supported coding agents.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
- [ ] Follows [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529406
base-commit: 3a859ae533dc6da36489fdfbf032d6c0bf48a822
