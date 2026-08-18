From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shiboken6-generator: 6.11.1 -> 6.11.2
Date: Tue, 18 Aug 2026 12:32:58 +0000
Message-ID: <553904.patch.eb52ce182336@nixpkgs.nixlore.dev>
In-Reply-To: <553904@nixpkgs.nixlore.dev>
References: <553904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553904/commits/eb52ce182336fb5286d8aab77845e9e69d3f259f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shiboken6-generator/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shiboken6-generator/default.nix b/pkgs/development/python-modules/shiboken6-generator/default.nix
index efb0e527ae14..87713916aa2f 100644
--- a/pkgs/development/python-modules/shiboken6-generator/default.nix
+++ b/pkgs/development/python-modules/shiboken6-generator/default.nix
@@ -12,12 +12,12 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "shiboken6-generator";
-  version = "6.11.1";
+  version = "6.11.2";
 
   src = fetchgit {
     url = "https://code.qt.io/pyside/pyside-setup.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m1vBGIUOgjx+0/MkiCASP6HaX5YM2B/txnbww7dKjCk=";
+    hash = "sha256-52a1acai5Wia5aud571yC1YRRdi3qFzwvadUpIISviA=";
   };
 
   patches = [
