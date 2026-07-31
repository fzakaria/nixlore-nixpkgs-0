From: "jsternberg" <jsternberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docker: add extraCliPlugins to package definition
Date: Fri, 31 Jul 2026 17:32:52 +0000
Message-ID: <547843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547843
X-GitHub-Login: jsternberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Adds an `extraCliPlugins` option to the package definition to include
additional arbitrary docker plugins. This allows injecting plugins that
aren't included by default in the package definition to be usable by the
CLI without changing the full package definition which allows overrides
to include extra packages that aren't included in nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547843
base-commit: 0a92c685e5d8901eda77a7a586220482ce6e761f
