From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: move hoogle docPackages into passthru
Date: Tue, 26 May 2026 13:16:12 +0000
Message-ID: <524444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524444
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can get very big and lead to "command line length exceeded" errors when building hoogle databases for large numbers of packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524444
base-commit: a34c2a033d856509096ba31a80e63090f23e0af0
