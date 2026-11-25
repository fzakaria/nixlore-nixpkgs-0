From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencommit: 3.3.11 -> 3.3.12
Date: Wed, 25 Nov 2026 15:16:28 +0000
Message-ID: <593126.patch.e221aca5fdff@nixpkgs.nixlore.dev>
In-Reply-To: <593126@nixpkgs.nixlore.dev>
References: <593126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593126/commits/e221aca5fdffbef6c469c5c57e184e1e5aa3ee1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencommit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencommit/package.nix b/pkgs/by-name/op/opencommit/package.nix
index 374d1afbecfa..79ea75b926b4 100644
--- a/pkgs/by-name/op/opencommit/package.nix
+++ b/pkgs/by-name/op/opencommit/package.nix
@@ -10,20 +10,20 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "opencommit";
-  version = "3.3.11";
+  version = "3.3.12";
 
   src = fetchFromGitHub {
     owner = "di-sukharev";
     repo = "opencommit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wYwZlqItbjNjdScvPIx8/8ND3FTRsXwwu6e2WI19HcU=";
+    hash = "sha256-5mI7D+KUXkLLuRi18IqI+xOiW49YKNbvG6MkAzbfl6I=";
     postFetch = ''
       # Fix lockfile issues with bundled dependencies
       ${lib.getExe npm-lockfile-fix} $out/package-lock.json
     '';
   };
 
-  npmDepsHash = "sha256-ID7xdL6loDYsCYzQgLp5daTYsIEyJQGK1VoKIZjlxgU=";
+  npmDepsHash = "sha256-m4TtvXOffgJV6ZlhGLslnllOdRTl4Q5EriE6r24QYVI=";
 
   doCheck = true;
 
