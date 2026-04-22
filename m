From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roswell: 24.10.115 -> 26.02.116
Date: Wed, 22 Apr 2026 22:47:02 +0000
Message-ID: <512574.patch.828d758a2ec6@nixpkgs.nixlore.dev>
In-Reply-To: <512574@nixpkgs.nixlore.dev>
References: <512574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512574/commits/828d758a2ec6b3929c32a0cee5ea804849d36b2d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roswell/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ro/roswell/package.nix b/pkgs/by-name/ro/roswell/package.nix
index 9d545119ac26..3b6ab6e7a958 100644
--- a/pkgs/by-name/ro/roswell/package.nix
+++ b/pkgs/by-name/ro/roswell/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "roswell";
-  version = "24.10.115";
+  version = "26.02.116";
 
   src = fetchFromGitHub {
     owner = "roswell";
     repo = "roswell";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-2aYA1AzRPXaM82Sh+dMiQJcOAD0rzwV09VyLy0oS6as=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-saKCLr1Nmzl+zcPbYSXt7o82hh6vYhACCfUUzEs/31E=";
   };
 
   patches = [
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ hiro98 ];
     platforms = lib.platforms.unix;
     homepage = "https://github.com/roswell/roswell";
-    changelog = "https://github.com/roswell/roswell/blob/v${finalAttrs.version}/ChangeLog";
+    changelog = "https://github.com/roswell/roswell/blob/${finalAttrs.src.tag}/ChangeLog";
     mainProgram = "ros";
   };
 })
