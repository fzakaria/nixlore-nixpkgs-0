From: "sephalon" <me@sephalon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sat, 01 Nov 2025 21:37:51 +0000
Message-ID: <457641.patch.c541710bb2c7@nixpkgs.nixlore.dev>
In-Reply-To: <457641@nixpkgs.nixlore.dev>
References: <457641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457641/commits/c541710bb2c72591a55e424870be438c4e948598
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../gi/git-credential-email/git-credential-aol/default.nix | 7 ++-----
 .../git-credential-email/git-credential-gmail/default.nix  | 7 ++-----
 .../git-credential-outlook/default.nix                     | 7 ++-----
 .../git-credential-email/git-credential-yahoo/default.nix  | 7 ++-----
 .../gi/git-credential-email/git-msgraph/default.nix        | 7 ++-----
 .../gi/git-credential-email/git-protonmail/default.nix     | 7 ++-----
 pkgs/by-name/gi/git-credential-email/package.nix           | 6 +++---
 7 files changed, 15 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/gi/git-credential-email/git-credential-aol/default.nix b/pkgs/by-name/gi/git-credential-email/git-credential-aol/default.nix
index e6e59e22977c..3a5409093f6b 100644
--- a/pkgs/by-name/gi/git-credential-email/git-credential-aol/default.nix
+++ b/pkgs/by-name/gi/git-credential-email/git-credential-aol/default.nix
@@ -3,12 +3,9 @@
   callPackage,
 }:
 
-let
-  script = "git-credential-aol";
-in
 callPackage ../package.nix {
-  pname = script;
-  scripts = [ script ];
+  pname = "git-credential-aol";
+  scripts = [ "git-credential-aol" ];
   description = "Git credential helper for AOL accounts";
   license = lib.licenses.asl20;
 }
diff --git a/pkgs/by-name/gi/git-credential-email/git-credential-gmail/default.nix b/pkgs/by-name/gi/git-credential-email/git-credential-gmail/default.nix
index e1de10dbb148..1ceedb5bc7c6 100644
--- a/pkgs/by-name/gi/git-credential-email/git-credential-gmail/default.nix
+++ b/pkgs/by-name/gi/git-credential-email/git-credential-gmail/default.nix
@@ -3,12 +3,9 @@
   callPackage,
 }:
 
-let
-  script = "git-credential-gmail";
-in
 callPackage ../package.nix {
-  pname = script;
-  scripts = [ script ];
+  pname = "git-credential-gmail";
+  scripts = [ "git-credential-gmail" ];
   description = "Git credential helper for Gmail accounts";
   license = lib.licenses.asl20;
 }
diff --git a/pkgs/by-name/gi/git-credential-email/git-credential-outlook/default.nix b/pkgs/by-name/gi/git-credential-email/git-credential-outlook/default.nix
index 5e9dea67c528..a73a1001a0e3 100644
--- a/pkgs/by-name/gi/git-credential-email/git-credential-outlook/default.nix
+++ b/pkgs/by-name/gi/git-credential-email/git-credential-outlook/default.nix
@@ -3,12 +3,9 @@
   callPackage,
 }:
 
-let
-  script = "git-credential-outlook";
-in
 callPackage ../package.nix {
-  pname = script;
-  scripts = [ script ];
+  pname = "git-credential-outlook";
+  scripts = [ "git-credential-outlook" ];
   description = "Git credential helper for Microsoft Outlook accounts";
   license = lib.licenses.asl20;
 }
diff --git a/pkgs/by-name/gi/git-credential-email/git-credential-yahoo/default.nix b/pkgs/by-name/gi/git-credential-email/git-credential-yahoo/default.nix
index a5a3fccde364..038edad27a18 100644
--- a/pkgs/by-name/gi/git-credential-email/git-credential-yahoo/default.nix
+++ b/pkgs/by-name/gi/git-credential-email/git-credential-yahoo/default.nix
@@ -3,12 +3,9 @@
   callPackage,
 }:
 
-let
-  script = "git-credential-yahoo";
-in
 callPackage ../package.nix {
-  pname = script;
-  scripts = [ script ];
+  pname = "git-credential-yahoo";
+  scripts = [ "git-credential-yahoo" ];
   description = "Git credential helper for Yahoo accounts";
   license = lib.licenses.asl20;
 }
diff --git a/pkgs/by-name/gi/git-credential-email/git-msgraph/default.nix b/pkgs/by-name/gi/git-credential-email/git-msgraph/default.nix
index 5d6403c6936e..2de1cd6ee85b 100644
--- a/pkgs/by-name/gi/git-credential-email/git-msgraph/default.nix
+++ b/pkgs/by-name/gi/git-credential-email/git-msgraph/default.nix
@@ -3,12 +3,9 @@
   callPackage,
 }:
 
-let
-  script = "git-msgraph";
-in
 callPackage ../package.nix {
-  pname = script;
-  scripts = [ script ];
+  pname = "git-msgraph";
+  scripts = [ "git-msgraph" ];
   description = "Git helper to use Microsoft Graph API instead of SMTP to send emails";
   license = lib.licenses.asl20;
 }
diff --git a/pkgs/by-name/gi/git-credential-email/git-protonmail/default.nix b/pkgs/by-name/gi/git-credential-email/git-protonmail/default.nix
index ca4999b02abe..0e2b53f496d1 100644
--- a/pkgs/by-name/gi/git-credential-email/git-protonmail/default.nix
+++ b/pkgs/by-name/gi/git-credential-email/git-protonmail/default.nix
@@ -3,12 +3,9 @@
   callPackage,
 }:
 
-let
-  script = "git-protonmail";
-in
 callPackage ../package.nix {
-  pname = script;
-  scripts = [ script ];
+  pname = "git-protonmail";
+  scripts = [ "git-protonmail" ];
   description = "Git helper to use ProtonMail API to send emails";
   license = lib.licenses.gpl3Only;
 }
diff --git a/pkgs/by-name/gi/git-credential-email/package.nix b/pkgs/by-name/gi/git-credential-email/package.nix
index 088332fc6bf9..0e853cd058d0 100644
--- a/pkgs/by-name/gi/git-credential-email/package.nix
+++ b/pkgs/by-name/gi/git-credential-email/package.nix
@@ -3,7 +3,7 @@
   python3Packages,
   fetchFromGitHub,
   withOpencv ? false,
-  withPyqt6 ? if builtins.elem "git-protonmail" scripts then true else false,
+  withPyqt6 ? builtins.elem "git-protonmail" scripts,
   withQrcode ? true,
   pname ? "git-credential-email",
   scripts ? [
@@ -58,10 +58,10 @@ python3Packages.buildPythonApplication rec {
     install -D -t $out/bin ${lib.concatStringsSep " " scripts}
   '';
 
-  meta = rec {
+  meta = {
     inherit description license;
     homepage = "https://github.com/AdityaGarg8/git-credential-email";
-    changelog = "${homepage}/releases/tag/${src.tag}";
+    changelog = "https://github.com/AdityaGarg8/git-credential-email/releases/tag/${src.tag}";
     maintainers = with lib.maintainers; [ sephalon ];
   };
 }
