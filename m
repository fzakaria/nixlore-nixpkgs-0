From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sillytavern: 1.19.0 -> 1.19.1
Date: Fri, 20 Nov 2026 06:08:26 +0000
Message-ID: <590745.patch.a258a6553b11@nixpkgs.nixlore.dev>
In-Reply-To: <590745@nixpkgs.nixlore.dev>
References: <590745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590745/commits/a258a6553b11325da651a13c69d02fd6564935f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sillytavern/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
index ec00ddaabcb2..4fbd855a13a5 100644
--- a/pkgs/by-name/si/sillytavern/package.nix
+++ b/pkgs/by-name/si/sillytavern/package.nix
@@ -5,15 +5,15 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "sillytavern";
-  version = "1.19.0";
+  version = "1.19.1";
 
   src = fetchFromGitHub {
     owner = "SillyTavern";
     repo = "SillyTavern";
     tag = finalAttrs.version;
-    hash = "sha256-qBlR/4OnIyJeX9JWpzlrhGp/M+KeYqJDpAzI803jUqc=";
+    hash = "sha256-igzzV64pqD7d5nyFMuAbagTTuKY8m/BC3FKKjpi90IU=";
   };
-  npmDepsHash = "sha256-wAVmQuchjDXh7sTj8Q7+bJJoYCi7JdvlEeC5G9VtjMU=";
+  npmDepsHash = "sha256-DL+4AP7EVHdeKzuuxiTJQJJleXihkiow98OojTf1Uqs=";
 
   dontNpmBuild = true;
 
