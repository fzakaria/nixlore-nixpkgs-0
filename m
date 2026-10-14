From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_rocqPackages.jasmin:_2026.03.3_=E2=86=92_2026.09.0?=
Date: Wed, 14 Oct 2026 08:27:53 +0000
Message-ID: <573932.patch.d7f9209151a4@nixpkgs.nixlore.dev>
In-Reply-To: <573932@nixpkgs.nixlore.dev>
References: <573932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573932/commits/d7f9209151a45e1e81ae2fe385746a341901cdd8
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/jasmin/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocq-modules/jasmin/default.nix b/pkgs/development/rocq-modules/jasmin/default.nix
index 9f60d3b5a444..e0675683dbc0 100644
--- a/pkgs/development/rocq-modules/jasmin/default.nix
+++ b/pkgs/development/rocq-modules/jasmin/default.nix
@@ -20,14 +20,16 @@
     in
     with lib.versions;
     lib.switch coq.coq-version [
-      (case (range "8.20" "9.1") "2026.03.3")
+      (case (range "9.0" "9.1") "2026.09.0")
+      (case (range "8.20" "9.1") "2026.03.4")
       (case (isEq "8.19") "2025.02.2")
       (case (isEq "8.18") "2024.07.4")
     ] null;
   releaseRev = v: "v${v}";
 
-  release."2026.03.3".hash = "sha256-C41usqCbj/sKhWCIOdF4oVPRoqnWfIC58gyrDRnxPEw=";
-  release."2026.03.3".rev = "aad63329716bfc0489c2dd0cb5aaf0497ec2d324";
+  release."2026.09.0".hash = "sha256-PPhfiNIp2S8kTFL/xJHOZfNrCkG6FcrYSRmcglluQtw=";
+  release."2026.03.4".hash = "sha256-fR3FRl2+N2XEnhplk9GnSP4LfTHZKk22O9w9slS3xe4=";
+  release."2026.03.3".hash = "sha256-LY3683WHT0A3pXpszGAl8tkc7fCy5RufuPBVedBk298=";
   release."2026.03.1".hash = "sha256-CE+WbcG0lgKvaV/OSMlTp3fG+v82X41z/w7ynsM/LLg=";
   release."2026.03.0".hash = "sha256-MzdVbZhXlb9JFLsf+23yJNFiGJDBJZGbX6Ox3/U1EzA=";
   release."2025.06.1".hash = "sha256-wEL1tN0HUa1Eb7FiQOBA6sAkuonrAMdkqq8gu9/CED0=";
