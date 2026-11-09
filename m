From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clickclack: 0.2.3 -> 0.3.0
Date: Mon, 09 Nov 2026 00:43:15 +0000
Message-ID: <585200.patch.7dd0cbed45be@nixpkgs.nixlore.dev>
In-Reply-To: <585200@nixpkgs.nixlore.dev>
References: <585200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585200/commits/7dd0cbed45bea4b590fc7d3c858ccedf33ff48a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickclack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clickclack/package.nix b/pkgs/by-name/cl/clickclack/package.nix
index 3eeda9b090e9..489162282e77 100644
--- a/pkgs/by-name/cl/clickclack/package.nix
+++ b/pkgs/by-name/cl/clickclack/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clickclack";
-  version = "0.2.3";
+  version = "0.3.0";
 
   src = fetchFromSourcehut {
     owner = "~proycon";
     repo = "clickclack";
     rev = finalAttrs.version;
-    hash = "sha256-YmlbGEmZgT/30c+mWQzdz4rKc69d75zhoNUA5FdxdMc=";
+    hash = "sha256-YZiGjjJU6qwfRfHKY4jCuuAonTJWA4JuwsSxRxb3C7g=";
   };
 
   buildInputs = [
