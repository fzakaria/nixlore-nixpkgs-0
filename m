From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/33] copilot-language-server: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:04:58 +0000
Message-ID: <568021.patch.235ad5d5ec9f@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/235ad5d5ec9fadb5e7e910bd674e311ebeb7bc34
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copilot-language-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index 9b8a3c25a982..aeeb63e81df5 100644
--- a/pkgs/by-name/co/copilot-language-server/package.nix
+++ b/pkgs/by-name/co/copilot-language-server/package.nix
@@ -72,12 +72,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "Use GitHub Copilot with any editor or IDE via the Language Server Protocol";
     homepage = "https://github.com/features/copilot";
-    license = {
+    license = lib.licenses.mkLicense {
       deprecated = false;
       free = false;
       fullName = "GitHub Copilot Product Specific Terms";
       redistributable = false;
-      shortName = "GitHub Copilot License";
+      shortName = "GitHub-Copilot-License";
       url = "https://github.com/customer-terms/github-copilot-product-specific-terms";
     };
     sourceProvenance = with lib.sourceTypes; [
