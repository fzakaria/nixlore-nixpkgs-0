From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] radicle-node-unstable: 1.10.1 -> 1.10.2
Date: Fri, 28 Aug 2026 18:30:23 +0000
Message-ID: <557466.patch.738c90e975a9@nixpkgs.nixlore.dev>
In-Reply-To: <557466@nixpkgs.nixlore.dev>
References: <557466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557466/commits/738c90e975a9f7aceda8f276905c45094e237289
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/seed.radicle.dev/rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5/tree/CHANGELOG.md
---
 pkgs/by-name/ra/radicle-node-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-node-unstable/package.nix b/pkgs/by-name/ra/radicle-node-unstable/package.nix
index e4b98a70f3be..5f5a451c5c94 100644
--- a/pkgs/by-name/ra/radicle-node-unstable/package.nix
+++ b/pkgs/by-name/ra/radicle-node-unstable/package.nix
@@ -1,8 +1,8 @@
 { radicle-node }:
 
 radicle-node.override {
-  version = "1.10.1";
-  srcHash = "sha256-F+64o9z/al0iaLFyQHAYk/3jjf5T0FdgqaU3nEWIheg=";
-  cargoHash = "sha256-TLffetbkVwIbUDoI+96T99+lfYu2SIpGtwC0DbuJXnU=";
+  version = "1.10.2";
+  srcHash = "sha256-dlF1aoWqqGsSCTarT/8xl/WH8Hs9vAlk0BSQoGj1TR0=";
+  cargoHash = "sha256-X+/SWtRToZHjJ1Eha3bbYNYAzEvJdX4bAOrl5G5vYU8=";
   updateScript = ./update-unstable.sh;
 }
