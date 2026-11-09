From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu: 2609a -> 2609b
Date: Mon, 09 Nov 2026 22:36:54 +0000
Message-ID: <585743.patch.cf6d20ce329e@nixpkgs.nixlore.dev>
In-Reply-To: <585743@nixpkgs.nixlore.dev>
References: <585743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585743/commits/cf6d20ce329ea39d12b644e003c4c7b24ecbabc0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5163476bdd95099d0c97e7057dfa42d0f767205)
---
 pkgs/by-name/do/dolphin-emu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index dfa83e297d70..52eb492a76bc 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -56,13 +56,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dolphin-emu";
-  version = "2609a"; # Please backport to stable for netplay compat
+  version = "2609b"; # Please backport to stable for netplay compat
 
   src = fetchFromGitHub {
     owner = "dolphin-emu";
     repo = "dolphin";
     tag = finalAttrs.version;
-    hash = "sha256-0yQVW7Q3EKqfGihVA9I8Ucs0Hn/QVGVXuZ8ePbCZ5TQ=";
+    hash = "sha256-7e9wjc0+B25qDKzILz18z0cMMdUczRUDvsh8mKLAM2c=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
@@ -192,7 +192,7 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "([0-9]+)"
+        "([0-9]+[a-z]*)"
       ];
     };
   };
