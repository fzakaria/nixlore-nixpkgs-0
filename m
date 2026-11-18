From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uclibc-ng: 1.0.59 -> 1.0.60
Date: Wed, 18 Nov 2026 23:55:09 +0000
Message-ID: <590164.patch.5b31dc468bb6@nixpkgs.nixlore.dev>
In-Reply-To: <590164@nixpkgs.nixlore.dev>
References: <590164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590164/commits/5b31dc468bb67153d3346a37eae3d394808fc75d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/uclibc-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
index bb7ec4230d17..4b4af3770292 100644
--- a/pkgs/by-name/uc/uclibc-ng/package.nix
+++ b/pkgs/by-name/uc/uclibc-ng/package.nix
@@ -69,13 +69,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "uclibc-ng";
-  version = "1.0.59";
+  version = "1.0.60";
 
   src = fetchFromGitHub {
     owner = "wbx-github";
     repo = "uclibc-ng";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-x5uQlzxkO+sRBYQCYX016iGT0VgjYu0U1vHlnS3it50=";
+    hash = "sha256-RCtmIdZpKZp6a4nXVoVCQDpJ5q2Aj97lA3y1oehFYCw=";
   };
 
   configurePhase = ''
