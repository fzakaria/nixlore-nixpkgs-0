From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] floorp: 11.29.0 -> 11.30.0
Date: Wed, 20 Aug 2025 17:39:34 +0000
Message-ID: <435334.patch.62239bc159bb@nixpkgs.nixlore.dev>
In-Reply-To: <435334@nixpkgs.nixlore.dev>
References: <435334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435334/commits/62239bc159bb03b91e6bff11bb3a44a39f2c56fc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git changelog: https://github.com/Floorp-Projects/Floorp/compare/v11.29.0...v11.30.0
Release notes: https://blog.floorp.app/en/release/11.30.0.html

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
(cherry picked from commit d68f0be90c0baa159efc8a25f3068b1b27413507)
---
 pkgs/applications/networking/browsers/floorp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index 141699f7f7dd..8587583633e8 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -9,7 +9,7 @@
 (
   (buildMozillaMach rec {
     pname = "floorp";
-    packageVersion = "11.29.0";
+    packageVersion = "11.30.0";
     applicationName = "Floorp";
     binaryName = "floorp";
     branding = "browser/branding/official";
@@ -17,14 +17,14 @@
     allowAddonSideload = true;
 
     # Must match the contents of `browser/config/version.txt` in the source tree
-    version = "128.13.0";
+    version = "128.14.0";
 
     src = fetchFromGitHub {
       owner = "Floorp-Projects";
       repo = "Floorp";
       fetchSubmodules = true;
       rev = "v${packageVersion}";
-      hash = "sha256-uTTI9n99P4hHDf849lR7oiNGLbCa03ivjE1xF0gyT4Y=";
+      hash = "sha256-4IAN0S9JWjaGXtnRUJz3HqUm+ZWL7KmryLu8ojSXiqg=";
     };
 
     extraConfigureFlags = [
