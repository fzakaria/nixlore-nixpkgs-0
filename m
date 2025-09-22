From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenkins: 2.516.2 -> 2.516.3
Date: Mon, 22 Sep 2025 16:40:31 +0000
Message-ID: <445267.patch.d900ea62153a@nixpkgs.nixlore.dev>
In-Reply-To: <445267@nixpkgs.nixlore.dev>
References: <445267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445267/commits/d900ea62153aafbbe010fa7fa87a1a22369e8c84
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-5115, CVE-2025-59474, CVE-2025-59475 and CVE-2025-59476.

https://www.jenkins.io/security/advisory/2025-09-17/

Other changes:
https://www.jenkins.io/changelog/2.516.3/

(cherry picked from commit 8ea0a0ab3a48771cc32f2b3b264fb51a7921baf5)
---
 pkgs/by-name/je/jenkins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jenkins/package.nix b/pkgs/by-name/je/jenkins/package.nix
index d81fe1d9f53f..6ce8090f240e 100644
--- a/pkgs/by-name/je/jenkins/package.nix
+++ b/pkgs/by-name/je/jenkins/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jenkins";
-  version = "2.516.2";
+  version = "2.516.3";
 
   src = fetchurl {
     url = "https://get.jenkins.io/war-stable/${finalAttrs.version}/jenkins.war";
-    hash = "sha256-7WucCZXXgGLgVcekKgVbZRh8TSbqNvubSdjy3Ya8b8g=";
+    hash = "sha256-gbOrzA8kzqSOdO/+FS9p3F8NiA7cDCc3xhRGs8WZLAA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
