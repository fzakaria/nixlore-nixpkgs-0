From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.seekpath: 2.2.0 -> 2.2.1
Date: Wed, 15 Jul 2026 11:24:28 +0000
Message-ID: <542202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542202
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates seekpath to 2.2.1 and follows the upstream repository transfer to `materialscloud-org`.

Changelog: https://github.com/materialscloud-org/seekpath/blob/v2.2.1/CHANGELOG.md#v221

Supersedes #502993 by addressing the requested repository-owner change.

## Things done

- [x] Built on x86_64-linux with `nix build .#python3Packages.seekpath`.
- [x] Package test suite: 76 tests passed; runtime dependency and import checks passed.
- [x] `nixpkgs-review rev HEAD -b master -p python3Packages.seekpath --no-shell`: 1 package built.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542202
base-commit: d86d5e157fcfdaa2d9ec0adfbeb32fa179fe89d0
