From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] depthcharge-tools: postmarketos -> nura
Date: Fri, 30 Oct 2026 10:27:52 +0000
Message-ID: <580913.patch.a42cb125532b@nixpkgs.nixlore.dev>
In-Reply-To: <580913@nixpkgs.nixlore.dev>
References: <580913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580913/commits/a42cb125532baaba1f9e1c236f6e77066cb81ec9
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/depthcharge-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/depthcharge-tools/package.nix b/pkgs/by-name/de/depthcharge-tools/package.nix
index 48dc6bbd6958..13fdd7a49214 100644
--- a/pkgs/by-name/de/depthcharge-tools/package.nix
+++ b/pkgs/by-name/de/depthcharge-tools/package.nix
@@ -17,8 +17,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "depthcharge-tools";
   version = "0.7.1";
   src = fetchFromGitLab {
-    domain = "gitlab.postmarketos.org";
-    owner = "postmarketOS";
+    domain = "gitlab.nura.eco";
+    owner = "nura";
     repo = "depthcharge-tools";
     tag = "v${finalAttrs.version}";
     hash = "sha256-kwtl/hUZ57quVQRSHLWHCzSuUmhH/uOfoGkcvqvF8rQ=";
@@ -58,7 +58,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "Tools to manage the Chrome OS bootloader";
-    homepage = "https://gitlab.postmarketos.org/postmarketOS/depthcharge-tools";
+    homepage = "https://gitlab.nura.eco/nura/depthcharge-tools";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.ninelore ];
