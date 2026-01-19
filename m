From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadow: 4.19.0 -> 4.19.1
Date: Mon, 19 Jan 2026 05:49:34 +0000
Message-ID: <481542.patch.a8c65a553b8f@nixpkgs.nixlore.dev>
In-Reply-To: <481542@nixpkgs.nixlore.dev>
References: <481542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481542/commits/a8c65a553b8f6ea8b906cc27498c6f7ce58a589c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shadow-maint/shadow/releases/tag/4.19.1
---
 pkgs/by-name/sh/shadow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index 40d3b1c342b2..ec5e8514a64e 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -33,13 +33,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadow";
-  version = "4.19.0";
+  version = "4.19.1";
 
   src = fetchFromGitHub {
     owner = "shadow-maint";
     repo = "shadow";
     tag = finalAttrs.version;
-    hash = "sha256-c9VsFPdByLwhQoYt2oYiFOKiP0YF3OYRIEdOWAAJKrk=";
+    hash = "sha256-7JrRWZ/c9mvainRM1N1mX56wngFPMQcRmbMcnRRRnWU=";
   };
 
   outputs = [
