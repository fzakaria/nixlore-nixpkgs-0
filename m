From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iocaine: 2.5.1 -> 3.0.1
Date: Wed, 03 Dec 2025 00:45:19 +0000
Message-ID: <467331.patch.c053a5b9f59a@nixpkgs.nixlore.dev>
In-Reply-To: <467331@nixpkgs.nixlore.dev>
References: <467331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467331/commits/c053a5b9f59a975a19c19287e0fd0ec2dcabcf32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iocaine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/io/iocaine/package.nix b/pkgs/by-name/io/iocaine/package.nix
index 94d2822207dd..7e0f6aca1336 100644
--- a/pkgs/by-name/io/iocaine/package.nix
+++ b/pkgs/by-name/io/iocaine/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "iocaine";
-  version = "2.5.1";
+  version = "3.0.1";
 
   src = fetchFromGitea {
     domain = "git.madhouse-project.org";
     owner = "iocaine";
     repo = "iocaine";
     tag = "iocaine-${version}";
-    hash = "sha256-213QLpGBKSsT9r8O27PyMom5+OGPz0VtRBevxswISZA=";
+    hash = "sha256-FLjoOAiKwxQ6fs/p943lb4+vM8cXHlThBCeyBdo1GRo=";
   };
 
-  cargoHash = "sha256-EgPGDlJX/m+v3f/tGIO+saGHoYrtiWLZuMlXEvsgnxE=";
+  cargoHash = "sha256-UDsF8OeylCz0YfmhZ+phfQfC9HpweI51G4OHnK1dDfk=";
 
   meta = {
     description = "Deadliest poison known to AI";
