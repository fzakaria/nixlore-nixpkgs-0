From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatter: 0-unstable-2025-08-12 -> 0-unstable-2025-08-25
Date: Thu, 04 Sep 2025 23:32:09 +0000
Message-ID: <440276.patch.ddbea230030d@nixpkgs.nixlore.dev>
In-Reply-To: <440276@nixpkgs.nixlore.dev>
References: <440276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440276/commits/ddbea230030dd53913fc0137685932242c2fbf57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flatter/package.nix b/pkgs/by-name/fl/flatter/package.nix
index b9d95d63924f..b192ba77b5a3 100644
--- a/pkgs/by-name/fl/flatter/package.nix
+++ b/pkgs/by-name/fl/flatter/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "flatter";
-  version = "0-unstable-2025-08-12";
+  version = "0-unstable-2025-08-25";
 
   src = fetchFromGitHub {
     owner = "keeganryan";
     repo = "flatter";
-    rev = "7757f6c1166ce5feda1cb829736976b8d20741fc";
-    hash = "sha256-n/JtSdX8kZIEXcxj344APRo7fuRIR8+ZeUnk7QX8f3Q=";
+    rev = "d2b8026f29b4a69e987b15d4b240f8a5053275d3";
+    hash = "sha256-NAefYPJ+syTmpDiOzkgKB1IZmgQ2DNmvLrtoBee/IX4=";
   };
 
   strictDeps = true;
