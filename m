From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] solaar: set `__structuredAttrs`, add changelog
Date: Fri, 17 Jul 2026 13:01:47 +0000
Message-ID: <542940.patch.b843237b4c1f@nixpkgs.nixlore.dev>
In-Reply-To: <542940@nixpkgs.nixlore.dev>
References: <542940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542940/commits/b843237b4c1fdff035ce5ff9463205ed9b062741
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solaar/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/so/solaar/package.nix b/pkgs/by-name/so/solaar/package.nix
index ddef3ae472b0..a1b487b07fba 100644
--- a/pkgs/by-name/so/solaar/package.nix
+++ b/pkgs/by-name/so/solaar/package.nix
@@ -28,6 +28,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-Z3rWGmFQmfJvsWiPgxQmfXMPHXAAiFneBaoSVIXnAV8=";
   };
 
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "udev"
@@ -102,6 +104,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       This tool requires either to be run with root/sudo or alternatively to have the udev rules files installed. On NixOS this can be achieved by setting `hardware.logitech.wireless.enable`.
     '';
     homepage = "https://pwr-solaar.github.io/Solaar/";
+    changelog = "https://github.com/pwr-Solaar/Solaar/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     mainProgram = "solaar";
     maintainers = with lib.maintainers; [
