From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qoi: 0-unstable-2026-05-29 -> 0-unstable-2026-09-27
Date: Wed, 30 Sep 2026 09:20:05 +0000
Message-ID: <568547.patch.0f882e9f4670@nixpkgs.nixlore.dev>
In-Reply-To: <568547@nixpkgs.nixlore.dev>
References: <568547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568547/commits/0f882e9f467057ab155734cc96dbe308484d42b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qoi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qo/qoi/package.nix b/pkgs/by-name/qo/qoi/package.nix
index 0d5f73e68041..ec5c1405ad5e 100644
--- a/pkgs/by-name/qo/qoi/package.nix
+++ b/pkgs/by-name/qo/qoi/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qoi";
-  version = "0-unstable-2026-05-29"; # no upstream version yet.
+  version = "0-unstable-2026-09-27"; # no upstream version yet.
 
   src = fetchFromGitHub {
     owner = "phoboslab";
     repo = "qoi";
-    rev = "97bacc86a9c4abf5a2d452102dc26546c4c670b9";
-    hash = "sha256-9R43rWfpB2J6TXHoTt0u0LLiTY9XYmmph+pb7Y6aU84=";
+    rev = "ffb2d2cb74a1de60819b21b939f7209aa53e91c1";
+    hash = "sha256-iA5ohbiafJxqRuMrJ/JfcDOOzcI3HstfK1W8HRpJKIw=";
   };
 
   patches = [
