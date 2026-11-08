From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtengine: 0.2.3 -> 0.2.4
Date: Sun, 08 Nov 2026 18:56:52 +0000
Message-ID: <585048.patch.9fb670230cba@nixpkgs.nixlore.dev>
In-Reply-To: <585048@nixpkgs.nixlore.dev>
References: <585048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585048/commits/9fb670230cba716528b3686e693fb5637fc8c505
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtengine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qt/qtengine/package.nix b/pkgs/by-name/qt/qtengine/package.nix
index 77d5e3ae0985..3045d025dba1 100644
--- a/pkgs/by-name/qt/qtengine/package.nix
+++ b/pkgs/by-name/qt/qtengine/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtengine";
-  version = "0.2.3";
+  version = "0.2.4";
 
   src = fetchFromGitHub {
     owner = "kossLAN";
     repo = "qtengine";
     tag = finalAttrs.version;
-    hash = "sha256-dzti6tZBSZ/ZOHcBe3rFt3iuDj5L/8B8JEsqe7xqDUQ=";
+    hash = "sha256-qITtV7EBgBOL59l9XvFQUUPBUnoGx0R1x8wvdPOtUC4=";
   };
 
   nativeBuildInputs = [
