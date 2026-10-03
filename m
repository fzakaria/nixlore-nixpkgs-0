From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.parsedmarc: 11.0.2 -> 11.0.3
Date: Sat, 03 Oct 2026 11:58:08 +0000
Message-ID: <569775.patch.2e3e3e26a5a2@nixpkgs.nixlore.dev>
In-Reply-To: <569775@nixpkgs.nixlore.dev>
References: <569775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569775/commits/2e3e3e26a5a2871279fb00b3dee5007943703440
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parsedmarc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
index 976ea957ef8c..2cd7a26391fe 100644
--- a/pkgs/development/python-modules/parsedmarc/default.nix
+++ b/pkgs/development/python-modules/parsedmarc/default.nix
@@ -45,14 +45,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "parsedmarc";
-  version = "11.0.2";
+  version = "11.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "domainaware";
     repo = "parsedmarc";
     tag = finalAttrs.version;
-    hash = "sha256-e7AU09oMV5G56mQXKSYlMVrZ7is5zsa2hmj/770sWig=";
+    hash = "sha256-fW482BFET4/cSIdeBgRKcaHgQk4HJSOpoKMtnZ9SRtM=";
   };
 
   postPatch = ''
