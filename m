From: "Ratchanan Srirattanamet" <peathot@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoneminder: 1.36.39+git20261015_41b48ee -> 1.36.39+git20261024_1c74bdd4
Date: Sat, 24 Oct 2026 17:58:59 +0000
Message-ID: <578413.patch.3288cace5741@nixpkgs.nixlore.dev>
In-Reply-To: <578413@nixpkgs.nixlore.dev>
References: <578413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578413/commits/3288cace574119385540c64a329c349b70120a03
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So upstream has backported another set of security fixes. One of them
is a fix for CVE-2026-72556 / GHSA-wgcm-2239-xjqc which has been tracked
by NixOS. Do another round of 1.36.x git snapshot bump to include this
fix and others.

Changelog: https://github.com/ZoneMinder/zoneminder/compare/41b48ee145b4012d173759210bd46e9deca7b821...1c74bdd4418e439e94cde80f00870a260a04a4f3

Fixes: https://github.com/NixOS/nixpkgs/issues/552178
Not-cherry-picked-because: unstable has advanced to 1.38.x series
---
 pkgs/by-name/zo/zoneminder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zo/zoneminder/package.nix b/pkgs/by-name/zo/zoneminder/package.nix
index 532ee1d83605..ca7afa5d9b2a 100644
--- a/pkgs/by-name/zo/zoneminder/package.nix
+++ b/pkgs/by-name/zo/zoneminder/package.nix
@@ -83,13 +83,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "zoneminder";
-  version = "1.36.39+git20261015_41b48ee";
+  version = "1.36.39+git20261024_1c74bdd4";
 
   src = fetchFromGitHub {
     owner = "ZoneMinder";
     repo = "zoneminder";
-    rev = "41b48ee145b4012d173759210bd46e9deca7b821";
-    hash = "sha256-+0PaB0PXgG0QS5Nc1MQSwF3cZkIFi038PahYZu7CjNY=";
+    rev = "1c74bdd4418e439e94cde80f00870a260a04a4f3";
+    hash = "sha256-bnJ4idogRhVwoDFPHws9e3RJO8MSmiIDDNuQ+TE9x+c=";
     fetchSubmodules = true;
   };
 
