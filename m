From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sideband: 2.0.0 -> 2.1.0
Date: Sat, 29 Aug 2026 19:29:14 +0000
Message-ID: <557796.patch.99673f06de8d@nixpkgs.nixlore.dev>
In-Reply-To: <557796@nixpkgs.nixlore.dev>
References: <557796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557796/commits/99673f06de8db04313964d7295b25140de8fe33a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sideband/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sideband/package.nix b/pkgs/by-name/si/sideband/package.nix
index 1019a28613a2..f7ea69df1e9b 100644
--- a/pkgs/by-name/si/sideband/package.nix
+++ b/pkgs/by-name/si/sideband/package.nix
@@ -7,7 +7,7 @@
 
 python313Packages.buildPythonApplication (finalAttrs: {
   pname = "sideband";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -29,7 +29,7 @@ python313Packages.buildPythonApplication (finalAttrs: {
     substituteInPlace sbapp/main.py \
       --replace-fail \
         "1.9.2" \
-        "2.0.0"
+        ${finalAttrs.version}
   '';
 
   build-system = with python313Packages; [
