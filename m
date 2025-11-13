From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] go-sendxmpp: Remove redundant passthru.tests.version
Date: Thu, 13 Nov 2025 15:57:07 +0000
Message-ID: <461286.patch.4a489f672e99@nixpkgs.nixlore.dev>
In-Reply-To: <461286@nixpkgs.nixlore.dev>
References: <461286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461286/commits/4a489f672e998a0948569de0e7c697a89ad38981
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-sendxmpp/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/go/go-sendxmpp/package.nix b/pkgs/by-name/go/go-sendxmpp/package.nix
index 55b32ccb4b93..18bcb21be46b 100644
--- a/pkgs/by-name/go/go-sendxmpp/package.nix
+++ b/pkgs/by-name/go/go-sendxmpp/package.nix
@@ -3,7 +3,6 @@
   fetchFromGitLab,
   lib,
   nix-update-script,
-  testers,
   versionCheckHook,
 }:
 
@@ -22,9 +21,6 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-fnaOgc8RPDQnxTWOLQx1kw0+qj1iaff+UkjnoJYdEG4=";
 
   passthru = {
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-    };
     updateScript = nix-update-script { };
   };
 
