From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] agda: skip eval errors in allPackages
Date: Mon, 23 Mar 2026 11:33:52 +0000
Message-ID: <502548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502548
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes `agda.tests.allPackages`, which currently fails when aliases are enabled because `agdaPackages.generic` throws an evaluation error.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/502548
base-commit: 9c21a998447409627a07e98ffa0f5aca0b6b116c
