From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdnf: 0.76.0 -> 0.77.0
Date: Thu, 03 Dec 2026 14:08:34 +0000
Message-ID: <597070.patch.a446bd4d6581@nixpkgs.nixlore.dev>
In-Reply-To: <597070@nixpkgs.nixlore.dev>
References: <597070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597070/commits/a446bd4d6581146b3afc04a5af63df5f65ec61f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdnf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdnf/package.nix b/pkgs/by-name/li/libdnf/package.nix
index 54fc507914dd..a39e36af5b48 100644
--- a/pkgs/by-name/li/libdnf/package.nix
+++ b/pkgs/by-name/li/libdnf/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdnf";
-  version = "0.76.0";
+  version = "0.77.0";
 
   outputs = [
     "out"
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rpm-software-management";
     repo = "libdnf";
     tag = finalAttrs.version;
-    hash = "sha256-KbEPWiIhY8MRZhUpqiHdh32lJcyeFHvkQdBuYq0OFSQ=";
+    hash = "sha256-wZSxABUf/wL8YTt3D2sRI7agVm/BbEEQHSoVC1VyE14=";
   };
 
   nativeBuildInputs = [
