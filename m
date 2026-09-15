From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solarus: 2.1.3 -> 2.1.4
Date: Tue, 15 Sep 2026 12:36:32 +0000
Message-ID: <563571.patch.863739e87658@nixpkgs.nixlore.dev>
In-Reply-To: <563571@nixpkgs.nixlore.dev>
References: <563571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563571/commits/863739e87658677d9f20ac50c761807cb043c761
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solarus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/solarus/package.nix b/pkgs/by-name/so/solarus/package.nix
index 460a927ab4a2..f74e02e18ece 100644
--- a/pkgs/by-name/so/solarus/package.nix
+++ b/pkgs/by-name/so/solarus/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "solarus";
-  version = "2.1.3";
+  version = "2.1.4";
 
   src = fetchFromGitLab {
     owner = "solarus-games";
     repo = "solarus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mneG7hkBRJZHkcBOLCAktgkprOpt8ti2qwtkK0SuMpA=";
+    hash = "sha256-gXqKDhjK6vZWFTBNDNCu5XTks7zr+ZUAIJregGEvtOc=";
   };
 
   outputs = [
