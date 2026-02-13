From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/25] juledoc: move env variable(s) into env for structuredAttrs
Date: Fri, 13 Feb 2026 11:02:08 +0000
Message-ID: <490081.patch.db3e62ca555c@nixpkgs.nixlore.dev>
In-Reply-To: <490081@nixpkgs.nixlore.dev>
References: <490081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490081/commits/db3e62ca555c26c8c479d272e15cb9e226b0b500
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/juledoc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ju/juledoc/package.nix b/pkgs/by-name/ju/juledoc/package.nix
index 7b31a47ab73e..80582890e3f8 100644
--- a/pkgs/by-name/ju/juledoc/package.nix
+++ b/pkgs/by-name/ju/juledoc/package.nix
@@ -18,7 +18,7 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ julec.hook ];
 
-  JULE_OUT_NAME = "juledoc";
+  env.JULE_OUT_NAME = "juledoc";
 
   meta = {
     description = "Official documentation generator for the Jule programming language";
