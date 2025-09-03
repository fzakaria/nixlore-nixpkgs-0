From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [25.05] ocamlPackages: fix some eval issues
Date: Wed, 03 Sep 2025 08:02:49 +0000
Message-ID: <439778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439778
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #437201.

ab0b16dd05b55be93a259d16118578257784208a didn't apply, because these throw had only been added on unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/439778
base-commit: aad190a112eed897374bce5cac49a64ae51d038d
