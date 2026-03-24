From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] olivetin: remove explicit `versionCheckProgram`
Date: Tue, 24 Mar 2026 20:45:27 +0000
Message-ID: <503151.patch.c4d040877ecf@nixpkgs.nixlore.dev>
In-Reply-To: <503151@nixpkgs.nixlore.dev>
References: <503151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503151/commits/c4d040877ecf21b03fba611d3c6084555efc72fa
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f12322ff1d3cb2b92f8192b29beb203410ba4526)
---
 pkgs/by-name/ol/olivetin/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ol/olivetin/package.nix b/pkgs/by-name/ol/olivetin/package.nix
index 7a1abd1bfd5e..cff5463b694a 100644
--- a/pkgs/by-name/ol/olivetin/package.nix
+++ b/pkgs/by-name/ol/olivetin/package.nix
@@ -119,7 +119,6 @@ buildGoModule (finalAttrs: {
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgram = "${placeholder "out"}/bin/OliveTin";
   versionCheckProgramArg = "-version";
   doInstallCheck = true;
 
