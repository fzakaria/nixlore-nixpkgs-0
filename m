From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/64] ocrodjvu: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:55:42 +0000
Message-ID: <572090.patch.373897a47ce4@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/373897a47ce46d08674cd4b25ca73e20031a8827
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocrodjvu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/ocrodjvu/package.nix b/pkgs/by-name/oc/ocrodjvu/package.nix
index a657929e5ed6..0cd64e3416aa 100644
--- a/pkgs/by-name/oc/ocrodjvu/package.nix
+++ b/pkgs/by-name/oc/ocrodjvu/package.nix
@@ -65,8 +65,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     tesseract5
   ];
 
-  unittestFlagsArray = [
-    "tests"
+  unittestFlags = [
+    "--start-directory=tests"
     "-v"
   ];
 
