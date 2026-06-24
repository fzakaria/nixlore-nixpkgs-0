From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gaugePlugins.js: 5.0.6 -> 5.0.8
Date: Wed, 24 Jun 2026 16:45:10 +0000
Message-ID: <535010.patch.76e2b110220b@nixpkgs.nixlore.dev>
In-Reply-To: <535010@nixpkgs.nixlore.dev>
References: <535010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535010/commits/76e2b110220b1743db8ebf9f73817446eac456ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gauge/plugins/js/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gauge/plugins/js/default.nix b/pkgs/by-name/ga/gauge/plugins/js/default.nix
index d65139b31323..5b52eb475ae8 100644
--- a/pkgs/by-name/ga/gauge/plugins/js/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/js/default.nix
@@ -8,17 +8,17 @@
 }:
 buildNpmPackage rec {
   pname = "gauge-plugin-js";
-  version = "5.0.6";
+  version = "5.0.8";
 
   src = fetchFromGitHub {
     owner = "getgauge";
     repo = "gauge-js";
     rev = "v${version}";
-    hash = "sha256-/hfsBoZ37A4W3uejmOnl6nZv0oCedkQFMNidqWb9DN8=";
+    hash = "sha256-ET5R5CCz8fEcgsBeCJ8KmLkasS5zWSO56dJQgSiD/Cs=";
     fetchSubmodules = true;
   };
 
-  npmDepsHash = "sha256-2kZDpRUegHqZOEc49h3+RRAbKroW7v63bXjzDAu/bCc=";
+  npmDepsHash = "sha256-lVd0hO5efxvBuvVgb7adWR7kkzrWj0vitpXAkM1jfPY=";
   npmBuildScript = "package";
 
   buildInputs = [ nodejs ];
