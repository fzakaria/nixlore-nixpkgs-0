From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ariang: 1.3.14 -> 1.3.15
Date: Mon, 05 Oct 2026 09:58:03 +0000
Message-ID: <570453.patch.85defeabcb00@nixpkgs.nixlore.dev>
In-Reply-To: <570453@nixpkgs.nixlore.dev>
References: <570453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570453/commits/85defeabcb00625dd0596a5894af5426a4aeb3b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ariang/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/ariang/package.nix b/pkgs/by-name/ar/ariang/package.nix
index 2b7b512c648f..65678edbb3a7 100644
--- a/pkgs/by-name/ar/ariang/package.nix
+++ b/pkgs/by-name/ar/ariang/package.nix
@@ -11,18 +11,18 @@
 
 buildNpmPackage rec {
   pname = "ariang";
-  version = "1.3.14";
+  version = "1.3.15";
 
   src = fetchFromGitHub {
     owner = "mayswind";
     repo = "AriaNg";
     tag = version;
-    hash = "sha256-wPFZGNqVveDj9Dh0QSxyy93K7G91CACD4RzmgjaRxjI=";
+    hash = "sha256-YgT5lUwer5tkP2gHYkTY1LhPJN51nZjSztp7oq0mgXw=";
   };
 
   nodejs = nodejs_22;
 
-  npmDepsHash = "sha256-D+yqIDeJki0h6bT8eia8W8Xbokjgl4nlBXLApfhMwVc=";
+  npmDepsHash = "sha256-7c2hA1E1sXzrlkqZLl2EHj0yLQCeIuyeVns6aVkX0hE=";
 
   makeCacheWritable = true;
 
