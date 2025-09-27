From: "Maxiem Geldhof" <maxiem.geldhof@mylighthouse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.cdktf-cli: 0.20.11 -> 0.21.0
Date: Sat, 27 Sep 2025 19:36:04 +0000
Message-ID: <446750.patch.144f6949d6e5@nixpkgs.nixlore.dev>
In-Reply-To: <446750@nixpkgs.nixlore.dev>
References: <446750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446750/commits/144f6949d6e591e190e50efb5f9a9a5dad6e55db
X-GitHub-Login: AurisAudentis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating nodePackages for the darwin build fix added in cdktf-cli 0.21.0
---
 .../elm/packages/node/node-composition.nix    |     5 +-
 .../elm/packages/node/node-packages.nix       |  1574 +-
 .../development/node-packages/composition.nix |     3 +-
 pkgs/development/node-packages/node-env.nix   |    16 +-
 .../node-packages/node-packages.nix           | 24623 ++++++++++------
 .../ethercalc/node-packages-generated.nix     |    74 +-
 .../web-apps/ethercalc/node-packages.nix      |     5 +-
 7 files changed, 15695 insertions(+), 10605 deletions(-)

[nixlore: this patch is 1616092 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/elm/packages/node/node-composition.nix b/pkgs/development/compilers/elm/packages/node/node-composition.nix
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.nix b/pkgs/development/compilers/elm/packages/node/node-packages.nix
diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/servers/web-apps/ethercalc/node-packages-generated.nix b/pkgs/servers/web-apps/ethercalc/node-packages-generated.nix
diff --git a/pkgs/servers/web-apps/ethercalc/node-packages.nix b/pkgs/servers/web-apps/ethercalc/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/144f6949d6e591e190e50efb5f9a9a5dad6e55db.patch
