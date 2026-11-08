From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] privatebin: 2.1.0 -> 2.1.1
Date: Sun, 08 Nov 2026 11:18:32 +0000
Message-ID: <584908.patch.df0cdb7b63b7@nixpkgs.nixlore.dev>
In-Reply-To: <584908@nixpkgs.nixlore.dev>
References: <584908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584908/commits/df0cdb7b63b7418bf7792ddb414bee335fdc5fce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b414beb7eb0447e271876f8e526a378fc69068b0)
---
 pkgs/by-name/pr/privatebin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/privatebin/package.nix b/pkgs/by-name/pr/privatebin/package.nix
index e62a63adf52b..3c583762328d 100644
--- a/pkgs/by-name/pr/privatebin/package.nix
+++ b/pkgs/by-name/pr/privatebin/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "privatebin";
-  version = "2.1.0";
+  version = "2.1.1";
 
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "PrivateBin";
     repo = "PrivateBin";
     tag = finalAttrs.version;
-    hash = "sha256-vh22kLRqgAXnTT2XqTnVcMQfEFBolcKd3ocSdrXnXPU=";
+    hash = "sha256-CTXvG/VWwwYqIZKPVgX5YupJOmcaIXLChooT33jqtsU=";
   };
 
   installPhase = ''
