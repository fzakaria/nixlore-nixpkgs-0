From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatter: 0-unstable-2025-03-28 -> 0-unstable-2025-08-12
Date: Fri, 15 Aug 2025 23:56:52 +0000
Message-ID: <434108.patch.2eea8414e385@nixpkgs.nixlore.dev>
In-Reply-To: <434108@nixpkgs.nixlore.dev>
References: <434108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434108/commits/2eea8414e3855236048423b7f026c125bc0b3746
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flatter/package.nix b/pkgs/by-name/fl/flatter/package.nix
index 216dc3138cbd..b9d95d63924f 100644
--- a/pkgs/by-name/fl/flatter/package.nix
+++ b/pkgs/by-name/fl/flatter/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "flatter";
-  version = "0-unstable-2025-03-28";
+  version = "0-unstable-2025-08-12";
 
   src = fetchFromGitHub {
     owner = "keeganryan";
     repo = "flatter";
-    rev = "13c4ef0f0abe7ad5db88b19a9196c00aa5cf067c";
-    hash = "sha256-k0FcIJARaXi602eqMSum+q1IaCs30Xi0hB/ZNNkXruw=";
+    rev = "7757f6c1166ce5feda1cb829736976b8d20741fc";
+    hash = "sha256-n/JtSdX8kZIEXcxj344APRo7fuRIR8+ZeUnk7QX8f3Q=";
   };
 
   strictDeps = true;
