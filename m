From: "Ign1x" <Ign1x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] con-terminal: init at 0.1.0-beta.111
Date: Sat, 26 Sep 2026 08:48:32 +0000
Message-ID: <567099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567099
X-GitHub-Login: Ign1x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Add [Con Terminal](https://github.com/nowledge-co/con-terminal), a GPU-accelerated terminal emulator with a built-in AI agent harness.

  The package installs the upstream x86_64-linux release, including the GUI application, CLI, desktop entry, and icon. It also provides a GitHub Releases update script.

  ## Things done

  - Built on platform:
    - [x] x86_64-linux
    - [ ] aarch64-linux
    - [ ] aarch64-darwin
  - Tested, as applicable:
    - [ ] NixOS tests.
    - [ ] Package tests at `passthru.tests`.
    - [ ] Tests in `lib/tests` or `pkgs/test`.
  - [x] Ran `nixpkgs-review` on this PR: `con-terminal` built on x86_64-linux.
  - [x] Tested basic GUI functionality on x86_64-linux.
  - Nixpkgs Release Notes
    - [ ] Package update: when the change is major or breaking.
  - NixOS Release Notes
    - [ ] Module addition: when adding a new NixOS module.
    - [ ] Module update: when the change is significant.
  - [x] Follows the automation/AI policy. The package and this PR description were prepared with assistance from Codex (OpenAI GPT-6) and reviewed by the submitter.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567099
base-commit: 1ff91299c7c160749fca96aaadb54f4dd62dd670
