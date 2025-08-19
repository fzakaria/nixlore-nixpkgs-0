From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "python3Packages.buildPythonPackage: default enabledTestPaths = [ "." ]"
Date: Tue, 19 Aug 2025 12:48:20 +0000
Message-ID: <434978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434978
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#425191

The default `pytest` behavior is not as simple as "current working directory", which potentially causes a lot of packages to fail.

See https://github.com/NixOS/nixpkgs/pull/425191#issuecomment-3200593179.

Fixes #434974

---
GitHub: https://github.com/NixOS/nixpkgs/pull/434978
base-commit: 71b99313a77f77807e3eee867a4ba96f9b0199e4
