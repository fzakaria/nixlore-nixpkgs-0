From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glab: 1.130.0 -> 1.131.0
Date: Tue, 24 Nov 2026 08:58:03 +0000
Message-ID: <592493.patch.7da7928382fd@nixpkgs.nixlore.dev>
In-Reply-To: <592493@nixpkgs.nixlore.dev>
References: <592493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592493/commits/7da7928382fd0dc500586ef7f8891b32476bba07
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/gitlab-org/cli/-/compare/v1.130.0...v1.131.0

Changelog: https://gitlab.com/gitlab-org/cli/-/releases/v1.131.0
---
 pkgs/by-name/gl/glab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index 09e95ebb1d8e..d55b5ac395e2 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -13,7 +13,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "glab";
-  version = "1.130.0";
+  version = "1.131.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGo127Module (finalAttrs: {
     owner = "gitlab-org";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9miIOYrUvUfvB6//j/gV19Sn85CCBkSAcY/cZ5sXO0I=";
+    hash = "sha256-Zfgd3OqU4EPJr0Cy/0ZY1OmHSqukBN1ZFZ11U9BnsOk=";
   };
 
-  vendorHash = "sha256-4Ate/Cm5gLoEjm9nEm6I7GHfQZjygalbhPiOrxYpDf8=";
+  vendorHash = "sha256-jNtobjqz1sa8wTckyt9OMNKI0QOwotM8TR9wxrkA/Ag=";
 
   ldflags = [
     "-s"
