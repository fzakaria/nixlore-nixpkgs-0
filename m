From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpdPackages.mod_mbtiles: fix version
Date: Tue, 28 Jul 2026 22:21:23 +0000
Message-ID: <546849.patch.e4b534301ea4@nixpkgs.nixlore.dev>
In-Reply-To: <546849@nixpkgs.nixlore.dev>
References: <546849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546849/commits/e4b534301ea41a986387847a137e2f4d01b780f7
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/apache-modules/mod_mbtiles/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/apache-modules/mod_mbtiles/default.nix b/pkgs/servers/http/apache-modules/mod_mbtiles/default.nix
index f2e68888fa03..c18e5021a0dd 100644
--- a/pkgs/servers/http/apache-modules/mod_mbtiles/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_mbtiles/default.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "mod_mbtiles";
-  version = "unstable-2022-05-25";
+  version = "0-unstable-2022-05-25";
 
   src = fetchFromGitHub {
     owner = "systemed";
