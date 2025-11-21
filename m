From: "fettgoenner" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] fixed changelog
Date: Fri, 21 Nov 2025 18:30:58 +0000
Message-ID: <463827.patch.19749a305c54@nixpkgs.nixlore.dev>
In-Reply-To: <463827@nixpkgs.nixlore.dev>
References: <463827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463827/commits/19749a305c54cf57a9dafaba7cc9fb33fa30cd30
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-gcg/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-gcg/package.nix b/pkgs/by-name/sc/scipopt-gcg/package.nix
index 2357476ded2c..faae8574e8a7 100644
--- a/pkgs/by-name/sc/scipopt-gcg/package.nix
+++ b/pkgs/by-name/sc/scipopt-gcg/package.nix
@@ -15,9 +15,6 @@ stdenv.mkDerivation rec {
   pname = "scipopt-gcg";
   version = "372-unstable-2025-10-11";
 
-  # To correlate scipVersion and version, check: https://scipopt.org/#news
-  scipVersion = "9.2.4";
-
   src = fetchFromGitHub {
     owner = "scipopt";
     repo = "gcg";
@@ -61,7 +58,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     maintainers = with lib.maintainers; [ fettgoenner ];
-    changelog = "https://scipopt.org/doc-${scipVersion}/html/RN${lib.versions.major scipVersion}.php";
+    changelog = "https://gcg.or.rwth-aachen.de/doc-3.5.0/RN${lib.versions.major version}${lib.versions.minor version}.html";
     description = "Branch-and-Price & Column Generation for Everyone";
     license = lib.licenses.lgpl3Plus;
     homepage = "https://gcg.zib.de";
