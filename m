From: "Ign1x" <Ign1x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] agentero: init at 0.11.4
Date: Sat, 26 Sep 2026 08:32:36 +0000
Message-ID: <567093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567093
X-GitHub-Login: Ign1x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  ## Description

  Add Agentero 0.11.4 for x86_64-linux from the upstream desktop `.deb` and separate CLI tarball. The CLI is installed as `agentero-cli` so both packages can coexist.

  Both packages use `passthru.updateScript` to track GitHub Releases.

  ## Things done

  - [x] Built `agentero` and `agentero-cli` on x86_64-linux.
  - [x] Confirmed both packages can coexist in a Nix environment.
  - [x] Ran both update scripts; they detected the current 0.11.4 release.
  - [x] Ran `nixpkgs-vet` and `nixpkgs-review`; both passed.
  - [x] Checked Nix formatting.
  - [x] Tested GUI startup and basic functionality on NixOS.

  **AI disclosure:** This contribution was prepared with Codex (OpenAI GPT-6) assistance. The commit includes an `Assisted-by:` trailer. Please keep this PR in draft until the contributor has reviewed the changes and tested the GUI.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567093
base-commit: a61d303b15cd7bd393d97a472db4bf4d27640959
