From: "vitorpavani" <vitorpavani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [release-25.11] keycloak-config-cli: init at 6.4.0
Date: Tue, 31 Mar 2026 12:27:10 +0000
Message-ID: <505335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505335
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #504480 to `release-25.11`.

**Conflict resolution**: `all-plugins.nix` had a conflict because `release-25.11` never included `keycloak-config-cli` in the plugins list (unlike master). The resolution keeps HEAD's version of `all-plugins.nix` untouched — the only meaningful change is adding `pkgs/by-name/ke/keycloak-config-cli/package.nix` as a top-level package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/505335
base-commit: 838ade155215ed0a13fb33268dd1aaa7b10ea239
