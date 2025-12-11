From: "Thomas Gerbet" <thomas.gerbet@enalean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenkins: 2.528.2 -> 2.528.3
Date: Thu, 11 Dec 2025 21:48:37 +0000
Message-ID: <469987.patch.33ac4026985b@nixpkgs.nixlore.dev>
In-Reply-To: <469987@nixpkgs.nixlore.dev>
References: <469987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469987/commits/33ac4026985bc5894a6d05c0262b19bf6fc413bf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-67635, CVE-2025-67636, CVE-2025-67637, CVE-2025-67638, CVE-2025-67639.
https://www.jenkins.io/security/advisory/2025-12-10/

Changes:
https://www.jenkins.io/changelog-stable/#v2.528.3
(cherry picked from commit fefa46b461977baf5745e6422922ba892ee01546)
---
 pkgs/by-name/je/jenkins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jenkins/package.nix b/pkgs/by-name/je/jenkins/package.nix
index e13b48274c34..bb909f57239a 100644
--- a/pkgs/by-name/je/jenkins/package.nix
+++ b/pkgs/by-name/je/jenkins/package.nix
@@ -18,11 +18,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "jenkins";
-  version = "2.528.2";
+  version = "2.528.3";
 
   src = fetchurl {
     url = "https://get.jenkins.io/war-stable/${finalAttrs.version}/jenkins.war";
-    hash = "sha256-YiWtzsAQ6gdcLWmP69vXLfduIV3WtsocV5u07Osq1cc=";
+    hash = "sha256-v6MfHjqs67W849UHbHPfl78MBWfuuNhzj1T2usSKvXQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
