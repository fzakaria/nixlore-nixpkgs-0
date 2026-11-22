From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oc: 0.5.8 -> 0.5.10
Date: Sun, 22 Nov 2026 02:26:28 +0000
Message-ID: <591563.patch.81eefc776449@nixpkgs.nixlore.dev>
In-Reply-To: <591563@nixpkgs.nixlore.dev>
References: <591563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591563/commits/81eefc77644955c6a3094cf64bf99a24c76e649e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/oc/package.nix b/pkgs/by-name/oc/oc/package.nix
index db4a65499d86..92854c7c28cd 100644
--- a/pkgs/by-name/oc/oc/package.nix
+++ b/pkgs/by-name/oc/oc/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "oc";
-  version = "0.5.8";
+  version = "0.5.10";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "only-cli";
     repo = "oc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fCQ+bwlkmb1d9uO6ux+h69LgKX57GQaTiY7tQgX7+q8=";
+    hash = "sha256-4kTmHm0i22WfAUFDGMYFmibS/eUwMcaeubi3bOjzrn4=";
   };
 
   nativeBuildInputs = [
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-Lsv5/5n592oqeo3Hq5JMXg+ADh6AajhGD0MrxUU6SFs=";
+    hash = "sha256-yx9SAESUBqm6GrSFUJnFqQE8pMmPsFgg+56/F5ZGpXU=";
   };
 
   dontNpmBuild = true;
