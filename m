From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] web-ext: 10.8.0 -> 10.9.0
Date: Thu, 03 Dec 2026 14:55:41 +0000
Message-ID: <597078.patch.f70c68e98e58@nixpkgs.nixlore.dev>
In-Reply-To: <597078@nixpkgs.nixlore.dev>
References: <597078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597078/commits/f70c68e98e58b019cec4c6d7f0a77b34e74769b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/web-ext/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/web-ext/package.nix b/pkgs/by-name/we/web-ext/package.nix
index 944697194c1e..d4a34f872c0f 100644
--- a/pkgs/by-name/we/web-ext/package.nix
+++ b/pkgs/by-name/we/web-ext/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "web-ext";
-  version = "10.8.0";
+  version = "10.9.0";
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "web-ext";
     rev = version;
-    hash = "sha256-GtBl7LNg/f2vSLsVW8/eyvmktyCunt/xq/AIk69XOmw=";
+    hash = "sha256-b/KmejL08ZgppvDr5K/AMABCoQn6MUW9RZDSA48/CPg=";
   };
 
-  npmDepsHash = "sha256-q6F7W8BUAdiagPNiwrZjj48WALuZLItd5TEV6OOCj4s=";
+  npmDepsHash = "sha256-6Ru+jVIpHlCM0CIdgVqx3uZ7HuFDJxtpd5zne89phAo=";
 
   npmBuildFlags = [ "--production" ];
 
