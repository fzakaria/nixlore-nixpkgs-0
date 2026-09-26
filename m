From: "Ign1x" <Ign1x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] deepseek-harness-desktop: init at 0.17.2
Date: Sat, 26 Sep 2026 07:31:53 +0000
Message-ID: <567080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567080
X-GitHub-Login: Ign1x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [DeepSeek Harness Desktop](https://github.com/dsh-tauri/deepseek-harness-desktop), a Tauri desktop application for running DeepSeek Harness locally.

The package installs the upstream x86_64 Linux `.deb`, patches its ELF dependencies, and retains the bundled resources, desktop entry, and icons. Its `passthru.updateScript` checks GitHub Releases for new versions.

 **AI disclosure:** This contribution was prepared with Codex (OpenAI GPT-6) assistance. The commit includes the required `Assisted-by:` trailer. Please keep this PR in draft until the contributor has reviewed the changes and tested the GUI.

  ## Things done

  - Built on platform:
    - [x] x86_64-linux
    - [ ] aarch64-linux
    - [ ] aarch64-darwin
  - [x] Built with `nix-build . -A deepseek-harness-desktop --no-out-link`.
  - [x] Ran the nixpkgs update script; it detected the current GitHub Release, `0.17.2`.
  - [x] Checked Nix formatting and validated the desktop file.
  - [ ] Ran `nixpkgs-review`.
  - [ ] Tested GUI startup and basic functionality on NixOS.
  - [ ] Reviewed the contribution against the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567080
base-commit: 36bebc5639fda7c20265de714291da8b628475ee
