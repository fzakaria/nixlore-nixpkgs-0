From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libirecovery: 1.3.1 -> 1.3.1-unstable-2026-08-23
Date: Mon, 07 Sep 2026 14:35:40 +0000
Message-ID: <560906.patch.5bae6ae944fa@nixpkgs.nixlore.dev>
In-Reply-To: <560906@nixpkgs.nixlore.dev>
References: <560906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560906/commits/5bae6ae944fa8990f6280e7215a7572d2bfd2a52
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds M5 Macs and MacBook Neo
---
 pkgs/by-name/li/libirecovery/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libirecovery/package.nix b/pkgs/by-name/li/libirecovery/package.nix
index ff82099b8e3e..b6c25dd9e95e 100644
--- a/pkgs/by-name/li/libirecovery/package.nix
+++ b/pkgs/by-name/li/libirecovery/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libirecovery";
-  version = "1.3.1";
+  version = "1.3.1-unstable-2026-08-23";
 
   outputs = [
     "out"
@@ -21,8 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = "libirecovery";
-    rev = finalAttrs.version;
-    hash = "sha256-CSDG8mOLvKAIpxmZnNLMKY1HvQIqk66/rkjmzq7F8vY=";
+    rev = "95dec3aa25b1e30654ca107eb971971f6a216520";
+    hash = "sha256-k8aHdfqqMBDOnzyp+4SBTIbXiro2DhDywFAu4o6VhaY=";
   };
 
   nativeBuildInputs = [
