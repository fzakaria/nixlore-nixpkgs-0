From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unicode-character-database: 17.0.0 -> 18.0.0
Date: Wed, 11 Mar 2026 03:27:32 +0000
Message-ID: <498709.patch.609537a7d883@nixpkgs.nixlore.dev>
In-Reply-To: <498709@nixpkgs.nixlore.dev>
References: <498709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498709/commits/609537a7d88359bde00bfe48f9eb5aab937b5045
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicode-character-database/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unicode-character-database/package.nix b/pkgs/by-name/un/unicode-character-database/package.nix
index a4e2fe9eef8b..e813fc3eba9c 100644
--- a/pkgs/by-name/un/unicode-character-database/package.nix
+++ b/pkgs/by-name/un/unicode-character-database/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "unicode-character-database";
-  version = "17.0.0";
+  version = "18.0.0";
 
   src = fetchurl {
     url = "https://www.unicode.org/Public/${version}/ucd/UCD.zip";
-    sha256 = "sha256-IGbRkJsuqTkWzgktocDuSAjqPvhAfJS08U9bfrJj0o4=";
+    sha256 = "sha256-yWHUQF7dFEtQUs+vi/fbVK9E68XbcYH4PGxS35npNjo=";
   };
 
   nativeBuildInputs = [
