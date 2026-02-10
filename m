From: "qskkk" <durand.romain.rd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] feat(git-fleet): upgrade to version 2.6.3
Date: Tue, 10 Feb 2026 16:42:23 +0000
Message-ID: <489137.patch.28360233aa5a@nixpkgs.nixlore.dev>
In-Reply-To: <489137@nixpkgs.nixlore.dev>
References: <489137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489137/commits/28360233aa5a7344fde2b5a4901b801d77ec3a20
X-GitHub-Login: qskkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  1 +
 pkgs/by-name/gi/git-fleet/package.nix | 10 +++++-----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3e08f793f9a4..5213a7394e24 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21739,6 +21739,7 @@
     github = "qrzbing";
     githubId = 23500397;
     name = "qrzbing";
+  };
   qskkk = {
     email = "durand.romain.rd@gmail.com";
     github = "qskkk";
diff --git a/pkgs/by-name/gi/git-fleet/package.nix b/pkgs/by-name/gi/git-fleet/package.nix
index a14505b12138..1eace1881ead 100644
--- a/pkgs/by-name/gi/git-fleet/package.nix
+++ b/pkgs/by-name/gi/git-fleet/package.nix
@@ -15,19 +15,19 @@ stdenv.mkDerivation (
     platformMap = {
       "x86_64-linux" = {
         name = "linux-amd64";
-        hash = "sha256-7+0OkWxNnzj8EpzL10LnHMbhO5EF8uhzlmmL9Klfl+E=";
+        hash = "sha256-cDh+46oPjLmR2jWN8u8IXLPdQZxADiwnyg/0ga/vO+M=";
       };
       "aarch64-linux" = {
         name = "linux-arm64";
-        hash = "sha256-hvkGRqn0Lm5Ch3L+2lcQcSO9LWmmAkIQQQ8vm+GKS88=";
+        hash = "sha256-1GM3PgzkSiaWbSCCrIT8emgT4Qez1zCsqVR4EFTyjPk=";
       };
       "x86_64-darwin" = {
         name = "darwin-amd64";
-        hash = "sha256-D4NAQBLXJSLxb4gZn4HcyRfq/hznbpCm+kzyZXQzMHo=";
+        hash = "sha256-oJD00U6phQ5uZQ7TDZBY0OJs4YKzY+YUehYGEZvRc/o=";
       };
       "aarch64-darwin" = {
         name = "darwin-arm64";
-        hash = "sha256-E/HrQ3ovhlR91Bjvq4654MzZaWYF8wdC9ChcEulsPiU=";
+        hash = "sha256-nHfxNPYuyVYCiUXr+sUCy6yBPqkID5Uy4WjHePzgOu4=";
       };
     };
 
@@ -37,7 +37,7 @@ stdenv.mkDerivation (
   in
   {
     pname = "git-fleet";
-    version = "2.4.2";
+    version = "2.6.3";
 
     src = fetchurl {
       url = "https://github.com/qskkk/git-fleet/releases/download/v${finalAttrs.version}/git-fleet-v${finalAttrs.version}-${platformInfo.name}.tar.gz";
