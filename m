From: "silicalet" <silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clash-verge-rev: 2.4.7 -> 2.5.1
Date: Mon, 25 May 2026 12:59:59 +0000
Message-ID: <524006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524006
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates clash-verge-rev to 2.5.1 and clash-verge-service-ipc to 2.3.0.

Tested locally:
- nix build --impure --no-link --expr '(import ./. {}).clash-verge-rev.service'
- nix build --impure --no-link --expr '(import ./. {}).clash-verge-rev'
- nix eval module service settings for programs.clash-verge.serviceMode
- git diff --check
- nixfmt-rfc-style --check

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524006
base-commit: 413bf4131d8d4c60c3806274586fa0a0e0347a05
