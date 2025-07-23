From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [25.05] writeReferencesToFile: move throw to aliases
Date: Wed, 23 Jul 2025 07:20:44 +0000
Message-ID: <427667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427667
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The throw has been removed on master in #409948. We should keep it on 25.05, but turn it into an alias.

Will enable the backport of #426629.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/427667
base-commit: cbb392c1be0d559bb26d9746951460d31dba5a08
