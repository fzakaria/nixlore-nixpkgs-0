From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerbolyze: fix wrapper
Date: Sat, 26 Jul 2025 02:36:22 +0000
Message-ID: <428496.patch.c577d75e0202@nixpkgs.nixlore.dev>
In-Reply-To: <428496@nixpkgs.nixlore.dev>
References: <428496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428496/commits/c577d75e0202b054ea01792688c1fb03b2be7df6
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gerbolyze/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/gerbolyze/package.nix b/pkgs/by-name/ge/gerbolyze/package.nix
index d0d72ba07198..507203064e72 100644
--- a/pkgs/by-name/ge/gerbolyze/package.nix
+++ b/pkgs/by-name/ge/gerbolyze/package.nix
@@ -81,7 +81,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   makeWrapperArgs = [
-    "--prefix PATH: ${
+    "--prefix PATH : ${
       lib.makeBinPath [
         resvg
         svg-flatten
