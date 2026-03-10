From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] olivetin: remove explicit `versionCheckProgram`
Date: Tue, 10 Mar 2026 19:00:50 +0000
Message-ID: <498611.patch.f12322ff1d3c@nixpkgs.nixlore.dev>
In-Reply-To: <498611@nixpkgs.nixlore.dev>
References: <498611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498611/commits/f12322ff1d3cb2b92f8192b29beb203410ba4526
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
