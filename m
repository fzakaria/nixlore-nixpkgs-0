From: "Connor Denihan" <188690869+cdenihan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alcove: 1.4.1 -> 1.5.1
Date: Fri, 30 Jan 2026 14:46:00 +0000
Message-ID: <485357.patch.ab0ba06f4bae@nixpkgs.nixlore.dev>
In-Reply-To: <485357@nixpkgs.nixlore.dev>
References: <485357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485357/commits/ab0ba06f4baef847c08ca4797cba998e5f0b6199
X-GitHub-Login: cdenihan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/henrikruscon/alcove-releases/releases/tag/1.5.1
---
 pkgs/by-name/al/alcove/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alcove/package.nix b/pkgs/by-name/al/alcove/package.nix
index 2d0ee0dd4561..cf24e49a565c 100644
--- a/pkgs/by-name/al/alcove/package.nix
+++ b/pkgs/by-name/al/alcove/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "alcove";
-  version = "1.4.1";
+  version = "1.5.1";
 
   src = fetchurl {
     url = "https://github.com/henrikruscon/alcove-releases/releases/download/${finalAttrs.version}/Alcove.zip";
-    hash = "sha256-9SYqvJqLC4h4AcK/F86S7H15PiW+tcmaF83ILdc/ejE=";
+    hash = "sha256:321c2d403b8328fe2f2cfbcec527bda58d96fff747a651e5bba62fc5fb3034e8";
   };
 
   sourceRoot = ".";
