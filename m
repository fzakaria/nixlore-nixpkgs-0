From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] pmbootstrap: postmarketos -> nura
Date: Fri, 30 Oct 2026 10:27:55 +0000
Message-ID: <580913.patch.266db5dc1f1f@nixpkgs.nixlore.dev>
In-Reply-To: <580913@nixpkgs.nixlore.dev>
References: <580913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580913/commits/266db5dc1f1feec90b01ae84645ecc695c074576
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmbootstrap/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
index 33810214d7c2..17ff8029947b 100644
--- a/pkgs/by-name/pm/pmbootstrap/package.nix
+++ b/pkgs/by-name/pm/pmbootstrap/package.nix
@@ -19,11 +19,11 @@ python3Packages.buildPythonApplication rec {
   pyproject = true;
 
   src = fetchFromGitLab {
-    owner = "postmarketOS";
+    owner = "nura";
     repo = "pmbootstrap";
     tag = version;
     hash = "sha256-1esDcRY9CbdvgvAyy/X4HI2F4GG0P/ddbhuNtC3etcM=";
-    domain = "gitlab.postmarketos.org";
+    domain = "gitlab.nura.eco";
   };
 
   pmb_test = "${src}/test";
@@ -77,8 +77,8 @@ python3Packages.buildPythonApplication rec {
   passthru.updateScript = gitUpdater { };
 
   meta = {
-    description = "Sophisticated chroot/build/flash tool to develop and install postmarketOS";
-    homepage = "https://gitlab.postmarketos.org/postmarketOS/pmbootstrap";
+    description = "Sophisticated chroot/build/flash tool to develop and install Nura";
+    homepage = "https://gitlab.nura.eco/nura/pmbootstrap";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       onny
