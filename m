From: "Emiliano Panaro" <dev@ronapa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] revpdf-editor: init at 1.0
Date: Sat, 18 Apr 2026 21:30:43 +0000
Message-ID: <511238.patch.0632c9ddfd0e@nixpkgs.nixlore.dev>
In-Reply-To: <511238@nixpkgs.nixlore.dev>
References: <511238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511238/commits/0632c9ddfd0e480b2bdc7792270a2bbf42fc1b86
X-GitHub-Login: e1618033
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           | 6 ++++++
 pkgs/by-name/re/revpdf-editor/package.nix | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 787280f1b699..304b1915b0a9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7516,6 +7516,12 @@
     githubId = 757125;
     name = "Dzmitry Lahoda";
   };
+  e1618033 = {
+    email  = "dev@ronapa.com";
+    github = "e1618033";
+    githubId = 277340975;
+    name   = "Emiliano Panaro";
+  };
   e-v-o-l-v-e = {
     email = "oss@imp-network.com";
     github = "e-v-o-l-v-e";
diff --git a/pkgs/by-name/re/revpdf-editor/package.nix b/pkgs/by-name/re/revpdf-editor/package.nix
index bb901b240c25..d5821a5def2f 100644
--- a/pkgs/by-name/re/revpdf-editor/package.nix
+++ b/pkgs/by-name/re/revpdf-editor/package.nix
@@ -16,9 +16,9 @@ appimageTools.wrapType2 rec {
 
   meta = with lib; {
     description = "PDF editor";
-    homepage    = "https://example.com";
+    homepage    = "https://revpdf.com";
     license     = licenses.unfree; # o la licenza corretta
     platforms   = [ "x86_64-linux" ];
-    maintainers = [ maintainers.B1os1618]; # solo se contribuisci a nixpkgs
+    maintainers = [ maintainers.e1618033]; # solo se contribuisci a nixpkgs
   };
 }
