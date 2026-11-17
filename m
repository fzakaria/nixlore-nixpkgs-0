From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] argonaut: 2.17.2 -> 2.20.0
Date: Tue, 17 Nov 2026 09:25:16 +0000
Message-ID: <589418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589418
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __argonaut__ from 2.17.2 to 2.20.0.

- Add `git` and `writableTmpDirAsHomeHook` to `nativeCheckInputs` so the tests can run `git` and write config to `$HOME` in the sandbox.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Ran unit tests (`GoCheckPhase` passed).
  - [x] Ran `versionCheckHook` (`argonaut version 2.20.0`).
  - [x] Built locally with `nix-build -A argonaut`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589418
base-commit: 929c2e36567a2a5cbc10e3e0a7946c94a656b7b2
