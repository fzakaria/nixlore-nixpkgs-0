From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odl-renderer: set meta.description
Date: Sun, 27 Sep 2026 21:22:34 +0000
Message-ID: <567658.patch.88b8d8a2f781@nixpkgs.nixlore.dev>
In-Reply-To: <567658@nixpkgs.nixlore.dev>
References: <567658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567658/commits/88b8d8a2f7818d16d959e39127812141773ade0e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odl-renderer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/odl-renderer/default.nix b/pkgs/development/python-modules/odl-renderer/default.nix
index 3e133d7446ad..2425624b3e59 100644
--- a/pkgs/development/python-modules/odl-renderer/default.nix
+++ b/pkgs/development/python-modules/odl-renderer/default.nix
@@ -87,7 +87,7 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
-    description = "";
+    description = "Pure image rendering from drawing instructions for e-paper displays";
     homepage = "https://github.com/OpenDisplay/odl-renderer";
     changelog = "https://github.com/OpenDisplay/odl-renderer/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
