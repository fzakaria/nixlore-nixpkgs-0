From: "Babakinha" <59146844+Babakinha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goofcord: 2.2.0 -> 2.2.1
Date: Tue, 05 May 2026 16:46:06 +0000
Message-ID: <516940.patch.e6e93ef65a42@nixpkgs.nixlore.dev>
In-Reply-To: <516940@nixpkgs.nixlore.dev>
References: <516940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516940/commits/e6e93ef65a420488ff0e0290b54cb516f0e15ffa
X-GitHub-Login: Babakinha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goofcord/node-modules.nix | 4 ++--
 pkgs/by-name/go/goofcord/package.nix      | 5 +++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/goofcord/node-modules.nix b/pkgs/by-name/go/goofcord/node-modules.nix
index d75d177312dd..066afae408b5 100644
--- a/pkgs/by-name/go/goofcord/node-modules.nix
+++ b/pkgs/by-name/go/goofcord/node-modules.nix
@@ -50,8 +50,8 @@ stdenv.mkDerivation {
 
   outputHash =
     {
-      x86_64-linux = "sha256-EEl+hrdMR6z1PAy+uIhl2UYtajXWiUQMQxIfYpMRw6Y=";
-      aarch64-linux = "sha256-ba+j8FGKNH3Mpql7xvLgHHuJxDGVlZ+TeZ3Oxsw3ot4=";
+      x86_64-linux = "sha256-2PH4qa4M/y4AzVT9dW4BK1jE3RWSr+NWY1AhU3cfUTE=";
+      aarch64-linux = "sha256-RGJGUdp3i6Q/tCuQ42NfF4eFGrrgoyhx1l14fPwlCN8=";
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
   outputHashAlgo = "sha256";
diff --git a/pkgs/by-name/go/goofcord/package.nix b/pkgs/by-name/go/goofcord/package.nix
index f80c809b4b3b..11726d250e0d 100644
--- a/pkgs/by-name/go/goofcord/package.nix
+++ b/pkgs/by-name/go/goofcord/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "goofcord";
-  version = "2.2.0";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "Milkshiift";
     repo = "GoofCord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BnaPw9edaI1nKAu421JBkI9dAV3Xu3Yr5VQILN0QUTM=";
+    hash = "sha256-qcgEUkPh671q9aJtge+PSbBTrg7vY+iz+H+SKXPFqFI=";
   };
 
   nativeBuildInputs = [
@@ -147,6 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       nyabinary
       miniharinn
+      baba
     ];
     platforms = lib.platforms.linux;
     mainProgram = "goofcord";
