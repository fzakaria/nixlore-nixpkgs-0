From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2026.1.0-unstable-2026-11-25 -> 2026.1.0-unstable-2026-12-08
Date: Wed, 09 Dec 2026 17:57:17 +0000
Message-ID: <599950.patch.b640af80739e@nixpkgs.nixlore.dev>
In-Reply-To: <599950@nixpkgs.nixlore.dev>
References: <599950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599950/commits/b640af80739e84c13da8a1c8426d83dbe01a71b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index ca533bf88746..a7077eebcd8d 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-11-25";
+  version = "2026.1.0-unstable-2026-12-08";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "5159fc34be5dabf2a7be5a7c07f3904cdfde27e7";
-    hash = "sha256-mQmd04yp0lIuy+L4xV9ctg4Ys/5S1hAcPkFq4/3jY74=";
+    rev = "ebf888a8756b9a770a4bf5e42ed0041146c93373";
+    hash = "sha256-tGQMolhtY71UpAlJ0wd2dKIgAk0NMx04PhKBns05ZRY=";
     fetchSubmodules = true;
   };
 
