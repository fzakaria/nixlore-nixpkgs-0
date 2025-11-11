From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] mob_mbtiles: modernise
Date: Tue, 11 Nov 2025 20:10:11 +0000
Message-ID: <460756.patch.4e6f723a9510@nixpkgs.nixlore.dev>
In-Reply-To: <460756@nixpkgs.nixlore.dev>
References: <460756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460756/commits/4e6f723a9510104fc1829ec1286ce4f3b02fe3d1
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/apache-modules/mod_mbtiles/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/http/apache-modules/mod_mbtiles/default.nix b/pkgs/servers/http/apache-modules/mod_mbtiles/default.nix
index 12296de0bf0b..f2e68888fa03 100644
--- a/pkgs/servers/http/apache-modules/mod_mbtiles/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_mbtiles/default.nix
@@ -6,15 +6,15 @@
   sqlite,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "mod_mbtiles";
   version = "unstable-2022-05-25";
 
   src = fetchFromGitHub {
     owner = "systemed";
-    repo = pname;
+    repo = "mod_mbtiles";
     rev = "f9d12a9581820630dd923c3c90aa8dcdcf65cb87";
-    sha256 = "sha256-wOoLSNLgh0YXHUFn7WfUkQXpyWsgCrVZlMg55rvi9q4=";
+    hash = "sha256-wOoLSNLgh0YXHUFn7WfUkQXpyWsgCrVZlMg55rvi9q4=";
   };
 
   buildInputs = [
