From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-manager: 0-unstable-2025-12-13 -> 0-unstable-2025-12-19
Date: Sat, 20 Dec 2025 12:28:13 +0000
Message-ID: <472695.patch.d63365e8a6ae@nixpkgs.nixlore.dev>
In-Reply-To: <472695@nixpkgs.nixlore.dev>
References: <472695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472695/commits/d63365e8a6ae49bacd4c48486e951f1d7a57bda6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/home-manager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/home-manager/package.nix b/pkgs/by-name/ho/home-manager/package.nix
index d2a0f2524d43..603f25507c6b 100644
--- a/pkgs/by-name/ho/home-manager/package.nix
+++ b/pkgs/by-name/ho/home-manager/package.nix
@@ -19,14 +19,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "home-manager";
-  version = "0-unstable-2025-12-13";
+  version = "0-unstable-2025-12-19";
 
   src = fetchFromGitHub {
     name = "home-manager-source";
     owner = "nix-community";
     repo = "home-manager";
-    rev = "d787ec69c3216ea33be1c0424fe65cb23aa8fb31";
-    hash = "sha256-KOP4QnkiRwiD5KEOr6ceF67rfTP1OqPmCCft6xDC3k4=";
+    rev = "bb35f07cc95a73aacbaf1f7f46bb8a3f40f265b5";
+    hash = "sha256-47Ee0bTidhF/3/sHuYnWRuxcCrrm0mBNDxBkOTd3wWQ=";
   };
 
   nativeBuildInputs = [
