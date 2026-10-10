From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: rename github user "riotbib" to "lennartmueh"
Date: Sat, 10 Oct 2026 10:24:21 +0000
Message-ID: <572442.patch.0ece71fd1beb@nixpkgs.nixlore.dev>
In-Reply-To: <572442@nixpkgs.nixlore.dev>
References: <572442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572442/commits/0ece71fd1beb36c21c38a2af3510fbf810d24b0a
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                    | 12 ++++++------
 pkgs/development/python-modules/stanza/default.nix |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a551785131c0..4b7f990b7113 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16415,6 +16415,12 @@
     github = "lenivaya";
     githubId = 49302467;
   };
+  lennartmueh = {
+    email = "lennart@cope.cool";
+    github = "lennartmueh";
+    githubId = 43172581;
+    name = "lennart";
+  };
   lenny = {
     name = "Lenny.";
     github = "LennyPenny";
@@ -24992,12 +24998,6 @@
     githubId = 1588935;
     name = "Rintaro Okamura";
   };
-  riotbib = {
-    email = "lennart@cope.cool";
-    github = "riotbib";
-    githubId = 43172581;
-    name = "lennart";
-  };
   ris = {
     email = "code@humanleg.org.uk";
     github = "risicle";
diff --git a/pkgs/development/python-modules/stanza/default.nix b/pkgs/development/python-modules/stanza/default.nix
index d76befaf0aba..bc155e2f37d5 100644
--- a/pkgs/development/python-modules/stanza/default.nix
+++ b/pkgs/development/python-modules/stanza/default.nix
@@ -63,7 +63,7 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/stanfordnlp/stanza/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      riotbib
+      lennartmueh
       Stebalien
     ];
   };
