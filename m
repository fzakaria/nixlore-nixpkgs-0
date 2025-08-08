From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-meta: Fix typos in comment and error message
Date: Fri, 08 Aug 2025 09:21:54 +0000
Message-ID: <431962.patch.4113779dd9e6@nixpkgs.nixlore.dev>
In-Reply-To: <431962@nixpkgs.nixlore.dev>
References: <431962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431962/commits/4113779dd9e60d27cb5b5f2488124a886b6c8a0e
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 0d6db8985019..ae445015f72f 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -119,7 +119,7 @@ let
 
   isMarkedInsecure = attrs: (attrs.meta.knownVulnerabilities or [ ]) != [ ];
 
-  # Alow granular checks to allow only some unfree packages
+  # Allow granular checks to allow only some unfree packages
   # Example:
   # {pkgs, ...}:
   # {
@@ -280,7 +280,7 @@ let
 
       however ${getNameWithVersion attrs} only has the outputs: ${builtins.concatStringsSep ", " actualOutputs}
 
-      and is missing the following ouputs:
+      and is missing the following outputs:
 
       ${concatStrings (builtins.map (output: "  - ${output}\n") missingOutputs)}
     '';
@@ -629,7 +629,7 @@ let
           else if valid == "warn" then
             (handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg; })
           else
-            throw "Unknown validitiy: '${valid}'"
+            throw "Unknown validity: '${valid}'"
         );
       };
 
