From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenkins: 2.568.1 -> 2.568.2
Date: Thu, 06 Aug 2026 07:09:39 +0000
Message-ID: <549790.patch.35636033d5f1@nixpkgs.nixlore.dev>
In-Reply-To: <549790@nixpkgs.nixlore.dev>
References: <549790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549790/commits/35636033d5f168f7f47468bdebf3f5c21f8e0012
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes following CVEs:

  * CVE-2026-70426
  * CVE-2026-70427
  * CVE-2026-70428
  * CVE-2026-70429
  * CVE-2026-70430

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit a5d20bef56422da975128af906f254cdf81f94ec)
---
 pkgs/by-name/je/jenkins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jenkins/package.nix b/pkgs/by-name/je/jenkins/package.nix
index 46338c62722f..fd2039199db9 100644
--- a/pkgs/by-name/je/jenkins/package.nix
+++ b/pkgs/by-name/je/jenkins/package.nix
@@ -18,11 +18,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "jenkins";
-  version = "2.568.1";
+  version = "2.568.2";
 
   src = fetchurl {
     url = "https://get.jenkins.io/war-stable/${finalAttrs.version}/jenkins.war";
-    hash = "sha256-WPJPOWX773cIYp++FY1RvxOP/Vd8rbyGtGNn6K0L64M=";
+    hash = "sha256-m7srMp5Scwun3s0aehCVmH9iUOx2H7IRV9uyy80e9ZA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
