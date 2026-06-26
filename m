From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.redisvl: enable `checkPhase` aspect in build
Date: Fri, 26 Jun 2026 22:59:51 +0000
Message-ID: <535851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535851
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigate if unit tests can be run in `check` phases and exclude any tests that require live dependencies. Additionally enable `versionCheckHook`.

> ...
> 
> side note: would be nice to have `versionCheck` phase completed since upstream tests do not run at all. Will create issue in backlog and may pick this up later.


_Originally posted by @debtquity in https://github.com/NixOS/nixpkgs/pull/535839#pullrequestreview-4583122922_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535851
