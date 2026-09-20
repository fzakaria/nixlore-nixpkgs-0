From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3Packages.requests-toolbelt: fix homepage
Date: Sun, 20 Sep 2026 03:09:03 +0000
Message-ID: <565116.patch.f4fe488928b7@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/f4fe488928b797e6803b7375a5e2ec9376a4b5e2
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/requests-toolbelt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/requests-toolbelt/default.nix b/pkgs/development/python-modules/requests-toolbelt/default.nix
index 59354d41092b..c029912372e0 100644
--- a/pkgs/development/python-modules/requests-toolbelt/default.nix
+++ b/pkgs/development/python-modules/requests-toolbelt/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Toolbelt of useful classes and functions to be used with requests";
-    homepage = "http://toolbelt.rtfd.org";
+    homepage = "https://toolbelt.readthedocs.io";
     changelog = "https://github.com/requests/toolbelt/blob/${finalAttrs.version}/HISTORY.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ matthiasbeyer ];
