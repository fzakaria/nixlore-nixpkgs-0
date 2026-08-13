From: "roli-lpci" <roli-lpci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hermeneutic: init at 0.1.8
Date: Thu, 13 Aug 2026 05:49:29 +0000
Message-ID: <552130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552130
X-GitHub-Login: roli-lpci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Hermeneutic 0.1.8, a Python CLI for mining correction evidence and running a deterministic English drift check.

Source: https://pypi.org/project/hermeneutic/0.1.8/

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests.
  - [ ] Package tests at `passthru.tests`.
- [ ] Ran `nixpkgs-review` on this PR (Nix is not installed locally).
- [ ] Tested a Nix-built binary (Nix is not installed locally).
- [x] Built the released 0.1.8 source distribution in an isolated Python environment and ran `hermeneutic --help`.
- [x] Fits the applicable contribution and package conventions.
- [x] Follows the automation/AI policy.

AI assistance disclosure: Codex (GPT-5) drafted the initial package definition. The submitted one-file diff and the released source distribution metadata were reviewed, and the released source distribution build plus CLI smoke test were run.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552130
base-commit: da997b4d6ae85df4b073600604a182d1aae43060
