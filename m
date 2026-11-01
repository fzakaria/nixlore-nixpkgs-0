From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-appservice-irc: 4.0.0 -> 4.0.1
Date: Sun, 01 Nov 2026 15:53:52 +0000
Message-ID: <581813.patch.d6e7a5f8e5e6@nixpkgs.nixlore.dev>
In-Reply-To: <581813@nixpkgs.nixlore.dev>
References: <581813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581813/commits/d6e7a5f8e5e62e26e60ceb4e92281d3c2e90c677
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-appservice-irc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-appservice-irc/package.nix b/pkgs/by-name/ma/matrix-appservice-irc/package.nix
index 6dcf8c5c3366..926ae7203eb9 100644
--- a/pkgs/by-name/ma/matrix-appservice-irc/package.nix
+++ b/pkgs/by-name/ma/matrix-appservice-irc/package.nix
@@ -14,13 +14,13 @@
 
 let
   pname = "matrix-appservice-irc";
-  version = "4.0.0";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "matrix-appservice-irc";
     tag = version;
-    hash = "sha256-bM1CUuFRBOg/4y50gI7ZLwnrbBU6pZlqyitTI2WeVsA=";
+    hash = "sha256-N3lMC+wxAxWr2CWN6z4RZkrgLtvz5WOBj4nl25sqAec=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
