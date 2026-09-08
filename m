From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] radicle-node-unstable: 1.10.2 -> 1.10.3
Date: Tue, 08 Sep 2026 14:57:56 +0000
Message-ID: <561298.patch.90d65d40033a@nixpkgs.nixlore.dev>
In-Reply-To: <561298@nixpkgs.nixlore.dev>
References: <561298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561298/commits/90d65d40033a7e87a16469d726e0bb6cc213dc01
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/seed.radicle.dev/rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5/tree/CHANGELOG.md
---
 pkgs/by-name/ra/radicle-node-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-node-unstable/package.nix b/pkgs/by-name/ra/radicle-node-unstable/package.nix
index 5f5a451c5c94..63d28071abb8 100644
--- a/pkgs/by-name/ra/radicle-node-unstable/package.nix
+++ b/pkgs/by-name/ra/radicle-node-unstable/package.nix
@@ -1,8 +1,8 @@
 { radicle-node }:
 
 radicle-node.override {
-  version = "1.10.2";
-  srcHash = "sha256-dlF1aoWqqGsSCTarT/8xl/WH8Hs9vAlk0BSQoGj1TR0=";
-  cargoHash = "sha256-X+/SWtRToZHjJ1Eha3bbYNYAzEvJdX4bAOrl5G5vYU8=";
+  version = "1.10.3";
+  srcHash = "sha256-xbVu+s4TQMc6fA8iUNq01y5lDxfC76Pwe6Z2rqA6C5Q=";
+  cargoHash = "sha256-zQ6XnDJt3pek0WzC0J8PY111LGuzZeSCZ1QxwYAhPWw=";
   updateScript = ./update-unstable.sh;
 }
