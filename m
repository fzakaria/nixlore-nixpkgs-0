From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] vimPlugins.unison: 1.5.0 -> 2.0.0
Date: Thu, 19 Nov 2026 10:36:20 +0000
Message-ID: <590331.patch.b06f1f388807@nixpkgs.nixlore.dev>
In-Reply-To: <590331@nixpkgs.nixlore.dev>
References: <590331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590331/commits/b06f1f38880742ff22b3d8e43d32b1446a9db82d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5549ee4e1687..c1f0964d86ae 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -19094,12 +19094,12 @@ final: prev: {
 
   unison = buildVimPlugin {
     pname = "unison";
-    version = "1.5.0";
+    version = "2.0.0";
     src = fetchFromGitHub {
       owner = "unisonweb";
       repo = "unison";
-      tag = "release/1.5.0";
-      hash = "sha256-AcnPXBqSl3oU0GfXglYwATkvVPnym2Y00PyQDQZ/WNU=";
+      tag = "release/2.0.0";
+      hash = "sha256-xBebuvbuvC8XuxNwAwOOkMM7wXH+G3ogSNkf2/xx9D4=";
     };
     meta.homepage = "https://github.com/unisonweb/unison/";
     meta.license = unfree;
