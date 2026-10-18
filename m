From: "ozturkkl" <ozturkkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] framework-control: ignore GitHub pre-releases in updateScript
Date: Sun, 18 Oct 2026 19:21:41 +0000
Message-ID: <575719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575719
X-GitHub-Login: ozturkkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream marks pre-releases only via the GitHub "pre-release" flag, with plain version tags (e.g. `0.5.6`). nix-update reads the releases ATOM feed by default, which does not carry that flag, so r-ryantm keeps proposing pre-releases (#575687). `--use-github-releases` makes nix-update use the releases API, which honors the flag.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
- [x] Formatted with nixfmt

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575719
base-commit: fa60a5b07193de65811d4f041b5c7c8ea9593afc
