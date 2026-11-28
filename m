From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpqxx: 7.10.7 -> 8.0.2
Date: Sat, 28 Nov 2026 11:17:31 +0000
Message-ID: <594539.patch.0dad6e6ed286@nixpkgs.nixlore.dev>
In-Reply-To: <594539@nixpkgs.nixlore.dev>
References: <594539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594539/commits/0dad6e6ed28615c5652e7db3309978c9ec0ec1ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpqxx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index cf894fe6a824..59e964ca8bdd 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -14,13 +14,13 @@
 # Should be solved when libpqxx 8.x is released.
 (if stdenv.cc.isGNU then gcc14Stdenv else stdenv).mkDerivation (finalAttrs: {
   pname = "libpqxx";
-  version = "7.10.7";
+  version = "8.0.2";
 
   src = fetchFromGitHub {
     owner = "jtv";
     repo = "libpqxx";
     rev = finalAttrs.version;
-    hash = "sha256-A33Z6xSIReYHHS3KerBSDTuo59tixduxXVEMfa/2I7A=";
+    hash = "sha256-f5mGtag+AfGCXDio/tE2TWhWx5VfVUrSUjX/Jwc5xsc=";
   };
 
   outputs = [
