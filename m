From: "Ign1x" <Ign1x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pi-desktop: init at 0.15.8
Date: Sat, 26 Sep 2026 09:12:07 +0000
Message-ID: <567109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567109
X-GitHub-Login: Ign1x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Add [PI-Desktop](https://github.com/vastsa/PI-Desktop), a local-first desktop application for AI coding agents.

  This packages the upstream x86_64-linux Electron release, including the desktop entry, icon, and host core. It also adds a GitHub Releases update script.

  Basic GUI functionality was tested on x86_64-linux. The package built successfully with `nixpkgs-review rev HEAD`; `nixpkgs-vet` and the update script also passed.

  This contribution and PR description were prepared with assistance from Codex (OpenAI GPT-6). The commit includes an `Assisted-by` trailer.

  ## Things done

  - Built on platform:
    - [x] x86_64-linux
    - [ ] aarch64-linux
    - [ ] aarch64-darwin
  - Tested, as applicable:
    - [ ] NixOS tests.
    - [ ] Package tests at `passthru.tests`.
    - [ ] Tests in `lib/tests` or `pkgs/test` for functions and core functionality.
  - [x] Ran `nixpkgs-review` on this PR.
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Nixpkgs Release Notes
    - [ ] Package update: when the change is major or breaking.
  - NixOS Release Notes
    - [ ] Module addition: when adding a new NixOS module.
    - [ ] Module update: when the change is significant.
  - [ ] Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md` and other READMEs.
  - [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567109
base-commit: 27245c44440698c31d5b3ff0806e59c92ff30e3e
