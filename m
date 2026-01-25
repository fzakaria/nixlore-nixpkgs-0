From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.qt6gtk2: 0.6 -> 0.7
Date: Sun, 25 Jan 2026 21:06:31 +0000
Message-ID: <483760.patch.8ad37d38378c@nixpkgs.nixlore.dev>
In-Reply-To: <483760@nixpkgs.nixlore.dev>
References: <483760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483760/commits/8ad37d38378c9134633122145f081dd2c3a78c2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qt6gtk2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/qt6gtk2/default.nix b/pkgs/tools/misc/qt6gtk2/default.nix
index 0bcd31da1850..bc6638ebb297 100644
--- a/pkgs/tools/misc/qt6gtk2/default.nix
+++ b/pkgs/tools/misc/qt6gtk2/default.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qt6gtk2";
-  version = "0.6";
+  version = "0.7";
 
   src = fetchFromGitLab {
     domain = "opencode.net";
     owner = "trialuser";
     repo = "qt6gtk2";
     tag = finalAttrs.version;
-    hash = "sha256-RJybIm0HllnYaPfsnci+9ZCGvvL9F2MC7dDbiK+L7bU=";
+    hash = "sha256-E8DeE+L3LY3KfXo6KpkG/egQcX+W3FJS1o8G469kP+U=";
   };
 
   buildInputs = [
