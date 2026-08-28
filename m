From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slowhttptest: 1.9.0 -> 1.10.0
Date: Fri, 28 Aug 2026 08:44:11 +0000
Message-ID: <557309.patch.7d81fbec5675@nixpkgs.nixlore.dev>
In-Reply-To: <557309@nixpkgs.nixlore.dev>
References: <557309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557309/commits/7d81fbec567542b23a738e911d1a8d7a2a2afbd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slowhttptest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slowhttptest/package.nix b/pkgs/by-name/sl/slowhttptest/package.nix
index ce8945ee04e9..89abefc08fcb 100644
--- a/pkgs/by-name/sl/slowhttptest/package.nix
+++ b/pkgs/by-name/sl/slowhttptest/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slowhttptest";
-  version = "1.9.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "shekyan";
     repo = "slowhttptest";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-rIvd3LykVAbDXtFWZ1EQ+QKeALzqwK6pq7In0BsCOFo=";
+    sha256 = "sha256-D1vzPoUwBUKQo/zCT0OW+53uM+GShE3Q27jicicico4=";
   };
 
   buildInputs = [ openssl ];
