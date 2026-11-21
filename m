From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathicgb: 1.4 -> 1.6
Date: Sat, 21 Nov 2026 23:59:45 +0000
Message-ID: <591526.patch.3f370e5d2a9c@nixpkgs.nixlore.dev>
In-Reply-To: <591526@nixpkgs.nixlore.dev>
References: <591526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591526/commits/3f370e5d2a9c095591ca580584fd571b0bb17eec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathicgb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mathicgb/package.nix b/pkgs/by-name/ma/mathicgb/package.nix
index f6cbbdcf9fbd..cab7c092719d 100644
--- a/pkgs/by-name/ma/mathicgb/package.nix
+++ b/pkgs/by-name/ma/mathicgb/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mathicgb";
-  version = "1.4";
+  version = "1.6";
 
   src = fetchFromGitHub {
     owner = "Macaulay2";
     repo = "mathicgb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-34ASkRPNH6d8TSJmyZmYZVOi1p02nHgMVXXWVJMNZ1c=";
+    hash = "sha256-dXU7AWHDU+RWadsuS0KWiSe5INwbslpVcCEyvj4WZn0=";
   };
 
   buildInputs = [
