From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vesta: remove obsolete ldflag
Date: Sun, 20 Sep 2026 19:31:25 +0000
Message-ID: <565320.patch.e019d8441b24@nixpkgs.nixlore.dev>
In-Reply-To: <565320@nixpkgs.nixlore.dev>
References: <565320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565320/commits/e019d8441b24a3e83f9898f458fda821011ca35b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesta/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ve/vesta/package.nix b/pkgs/by-name/ve/vesta/package.nix
index 46554ddf2de7..b679c535b2f6 100644
--- a/pkgs/by-name/ve/vesta/package.nix
+++ b/pkgs/by-name/ve/vesta/package.nix
@@ -20,10 +20,7 @@ buildGoModule (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  ldflags = [
-    "-s"
-    "-w"
-  ];
+  ldflags = [ "-s" ];
 
   doInstallCheck = true;
 
