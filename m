From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonDS: 1.1-unstable-2026-01-20 -> 1.1-unstable-2026-02-02
Date: Sat, 07 Feb 2026 09:27:05 +0000
Message-ID: <487894.patch.de047e519144@nixpkgs.nixlore.dev>
In-Reply-To: <487894@nixpkgs.nixlore.dev>
References: <487894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487894/commits/de047e51914441ddbfd2755608020c6a36a67f5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melonDS/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
index edd77825b4b3..6b05243ab6d7 100644
--- a/pkgs/by-name/me/melonDS/package.nix
+++ b/pkgs/by-name/me/melonDS/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "melonDS";
-  version = "1.1-unstable-2026-01-20";
+  version = "1.1-unstable-2026-02-02";
 
   src = fetchFromGitHub {
     owner = "melonDS-emu";
     repo = "melonDS";
-    rev = "73b38200fd0fa81b0bd4b3c1d2f9395a6ec5ac0b";
-    hash = "sha256-/JnAf+qknOaGl3RcRzCFIh4dFIcHxTwu8Woju+d0nUw=";
+    rev = "8104a20be1d8370499667da32a5196939e5af584";
+    hash = "sha256-8taczrHnez2lW++grMF/nfONZcGmq1Qg/QiuhXYHbms=";
   };
 
   nativeBuildInputs = [
