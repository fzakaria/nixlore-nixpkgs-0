From: "Ign1x" <Ign1x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chatgpt: support Linux at 26.924.22138
Date: Sat, 26 Sep 2026 09:24:12 +0000
Message-ID: <567112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567112
X-GitHub-Login: Ign1x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Add x86_64-linux support to the existing ChatGPT package using OpenAI's official APT release.

  Linux and Darwin retain their respective upstream versions and update scripts. The Linux package installs the desktop entry and icon, and tracks new versions through the APT package index. The existing Darwin package remains unchanged.

  The Linux package built with `nixpkgs-review rev HEAD`; `nixpkgs-vet` and the Linux update script also passed. The Darwin package's version, download URL, main program, and supported platform were checked for regressions.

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
  - [ ] Ran `nixpkgs-review` on this PR.
  - [x] Tested basic GUI functionality on x86_64-linux.
  - Nixpkgs Release Notes
    - [ ] Package update: when the change is major or breaking.
  - NixOS Release Notes
    - [ ] Module addition: when adding a new NixOS module.
    - [ ] Module update: when the change is significant.
  - [ ] Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md` and other READMEs.
  - [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567112
base-commit: 27245c44440698c31d5b3ff0806e59c92ff30e3e
