From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [25.05] top-level: various improvements to release.nix & co
Date: Tue, 02 Sep 2025 20:08:07 +0000
Message-ID: <439705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439705
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backports:
- #405039
- #430856
- #436841
- #437192
- #437195
- #437196

The changes worked well, this should not cause any problems.

I'm backporting this, because `release-outpaths.nix` / `release-attrpaths.nix` etc. belong to CI (Eval), thus are always backported. They are relatively tightly coupled to `release.nix`, thus the latter needs some backports as well. To make backporting easier to reason about and result in fewer conflicts, I'll just bring these commits along.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/439705
base-commit: d9cfae021d1383b58eb800581d567db11dca13af
