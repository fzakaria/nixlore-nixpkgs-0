From: "Ign1x" <Ign1x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pebrel: init at 1.9.1
Date: Sat, 26 Sep 2026 08:58:01 +0000
Message-ID: <567107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567107
X-GitHub-Login: Ign1x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


  Add [Pebrel](https://github.com/Kuddev/pebrel), a GPU-accelerated terminal for local and remote workflows.

  The package installs the upstream x86_64-linux preview release, including its desktop entry and icon. A GitHub Releases update script is included.

  ## Things done

  - Built on platform:
    - [x] x86_64-linux
    - [ ] aarch64-linux
    - [ ] aarch64-darwin
  - Tested, as applicable:
    - [ ] NixOS tests.
    - [ ] Package tests at `passthru.tests`.
    - [ ] Tests in `lib/tests` or `pkgs/test`.
  - [x] Ran `nixpkgs-review`: `pebrel` built on x86_64-linux.
  - [x] Tested basic GUI functionality on x86_64-linux.
  - [x] Follows the automation/AI policy. This contribution was prepared with assistance from Codex (OpenAI GPT-6); the commit includes an `Assisted-by` trailer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567107
base-commit: dddf2387333e9b3fd46c33787ed5b83e4436b4c7
