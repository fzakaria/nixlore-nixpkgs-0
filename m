From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leo-editor: 6.8.10 -> 6.9.0-4
Date: Tue, 01 Dec 2026 22:11:28 +0000
Message-ID: <596310.patch.93b9be397b52@nixpkgs.nixlore.dev>
In-Reply-To: <596310@nixpkgs.nixlore.dev>
References: <596310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596310/commits/93b9be397b520ca8c76306b88ba752b3e32a9b7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leo-editor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/leo-editor/package.nix b/pkgs/by-name/le/leo-editor/package.nix
index b9bbf50dd86f..307ef3a5eead 100644
--- a/pkgs/by-name/le/leo-editor/package.nix
+++ b/pkgs/by-name/le/leo-editor/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "leo-editor";
-  version = "6.8.10";
+  version = "6.9.0-4";
 
   src = fetchFromGitHub {
     owner = "leo-editor";
     repo = "leo-editor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7CFZvKjuovcLSIYUs/uRi+MCWH1aDHGL2pIQwwp7vhk=";
+    hash = "sha256-toyJdbTZVdAJMifE6o+PBvctmO4oBkPT46mOF6drP00=";
   };
 
   dontBuild = true;
