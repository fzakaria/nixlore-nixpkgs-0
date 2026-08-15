From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nnn: 5.2 -> 5.3
Date: Sat, 15 Aug 2026 19:38:12 +0000
Message-ID: <553077.patch.dd5b6da26288@nixpkgs.nixlore.dev>
In-Reply-To: <553077@nixpkgs.nixlore.dev>
References: <553077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553077/commits/dd5b6da26288d35dd0d3bf1d2c8b4f1ab0b0946d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nn/nnn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nn/nnn/package.nix b/pkgs/by-name/nn/nnn/package.nix
index 1577cb19589d..a306467167ed 100644
--- a/pkgs/by-name/nn/nnn/package.nix
+++ b/pkgs/by-name/nn/nnn/package.nix
@@ -28,13 +28,13 @@ assert withEmojis -> (!withIcons && !withNerdIcons);
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nnn";
-  version = "5.2";
+  version = "5.3";
 
   src = fetchFromGitHub {
     owner = "jarun";
     repo = "nnn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u+88aDHfOZ6bSkg6ahS6eNZWj2QCwJXKW+8nHR99kic=";
+    hash = "sha256-l6/q3eFX/M4hvxOuKm31Xh+UBV+McvH09Sa7yK2/+W4=";
   };
 
   patches = [
