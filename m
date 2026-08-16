From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] principia: 2026.07.15 -> 2026.08.16
Date: Sun, 16 Aug 2026 19:16:01 +0000
Message-ID: <553407.patch.14b087e4c8d5@nixpkgs.nixlore.dev>
In-Reply-To: <553407@nixpkgs.nixlore.dev>
References: <553407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553407/commits/14b087e4c8d5a855562ee24650cc70091376ba83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/principia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/principia/package.nix b/pkgs/by-name/pr/principia/package.nix
index 4c956d9f11d4..c2582dd68f69 100644
--- a/pkgs/by-name/pr/principia/package.nix
+++ b/pkgs/by-name/pr/principia/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "principia";
-  version = "2026.07.15";
+  version = "2026.08.16";
 
   src = fetchFromGitHub {
     owner = "Bithack";
     repo = "principia";
     tag = finalAttrs.version;
-    hash = "sha256-kIUi5vXXI3R2P4ZsbfLdfmRexfpk0zWZAMhUjreZPuA=";
+    hash = "sha256-7PPJvMG8uX6pvsqdkj66SUsSCstuKa9Wg5Pq6EwwRnY=";
   };
 
   nativeBuildInputs = [
