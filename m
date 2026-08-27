From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mvfst: 2026.07.27.00 -> 2026.08.24.00
Date: Thu, 27 Aug 2026 09:23:38 +0000
Message-ID: <556981.patch.d34f49983139@nixpkgs.nixlore.dev>
In-Reply-To: <556981@nixpkgs.nixlore.dev>
References: <556981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556981/commits/d34f4998313976f6e7819e55305c7080932e9a5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mv/mvfst/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
index ceea48d8cbba..af8174df38bc 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mvfst";
-  version = "2026.07.27.00";
+  version = "2026.08.24.00";
 
   outputs = [
     "out"
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "mvfst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H5T039YtYWP01UFtg7Y/7uGt9jhYEa7Q7j/9JhhSDfw=";
+    hash = "sha256-i2gp3dhNZTvuG5qvtKdgOCK5qrvCp/X6ApMAdIK/BOk=";
   };
 
   nativeBuildInputs = [
