From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gaugePlugins.js: 5.0.2 -> 5.0.5
Date: Tue, 19 May 2026 18:01:00 +0000
Message-ID: <522017.patch.5fadca6fdb63@nixpkgs.nixlore.dev>
In-Reply-To: <522017@nixpkgs.nixlore.dev>
References: <522017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522017/commits/5fadca6fdb63ebf1809ed8b7e8afa99efbe496fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gauge/plugins/js/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gauge/plugins/js/default.nix b/pkgs/by-name/ga/gauge/plugins/js/default.nix
index c988e3330f90..afe8454794ed 100644
--- a/pkgs/by-name/ga/gauge/plugins/js/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/js/default.nix
@@ -8,17 +8,17 @@
 }:
 buildNpmPackage rec {
   pname = "gauge-plugin-js";
-  version = "5.0.2";
+  version = "5.0.5";
 
   src = fetchFromGitHub {
     owner = "getgauge";
     repo = "gauge-js";
     rev = "v${version}";
-    hash = "sha256-CFjwdfU7KjYcG9EGF76j4iNXZqD5eGTsxbk2s//EKJ4=";
+    hash = "sha256-qWnBx6bvut/bSvFC8WPAetyAsF16Wz99Pq0tGg+YpZw=";
     fetchSubmodules = true;
   };
 
-  npmDepsHash = "sha256-R6XYgeVD8NlgLyqZywzeTBebYG5T4qdSUwEH73+nKRA=";
+  npmDepsHash = "sha256-HD1JsAewyzoUPKFwtpGGwjHWmYUpLSN3Spb5FW+3d10=";
   npmBuildScript = "package";
 
   buildInputs = [ nodejs ];
