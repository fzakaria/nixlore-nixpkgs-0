From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rqlite: 10.7.3 -> 10.8.1
Date: Sat, 05 Dec 2026 03:25:17 +0000
Message-ID: <597780.patch.def770f930a5@nixpkgs.nixlore.dev>
In-Reply-To: <597780@nixpkgs.nixlore.dev>
References: <597780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597780/commits/def770f930a5dd2f0fa294687e7092b656e920b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cbc5a268e1cb902d48d3cf8356c3cd01498e7494)
---
 pkgs/by-name/rq/rqlite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rq/rqlite/package.nix b/pkgs/by-name/rq/rqlite/package.nix
index 4860e872503f..694b1deca725 100644
--- a/pkgs/by-name/rq/rqlite/package.nix
+++ b/pkgs/by-name/rq/rqlite/package.nix
@@ -14,16 +14,16 @@ buildGo127Module (
     __structuredAttrs = true;
 
     pname = "rqlite";
-    version = "10.7.3";
+    version = "10.8.1";
 
     src = fetchFromGitHub {
       owner = "rqlite";
       repo = "rqlite";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-KRma6v3KCCwecLTsdaV+EQWvEK60rpDS7cXFd6U/FOI=";
+      hash = "sha256-BID3EOe+dnMIeO+lfwI9a9Mtlv+oJpLxq7TbLguPQt8=";
     };
 
-    vendorHash = "sha256-USNJD+bcw327yj+yD+eohtlwdWT86Bp455DE/Cjm6hg=";
+    vendorHash = "sha256-dVwJ3J8oB7P0Eyzos2sP7/qvf1GbNdLWZpqRO4lnPBc=";
 
     subPackages = [
       "cmd/rqlite"
