From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rqlite: 10.7.3 -> 10.8.1
Date: Mon, 30 Nov 2026 10:26:09 +0000
Message-ID: <595499.patch.cbc5a268e1cb@nixpkgs.nixlore.dev>
In-Reply-To: <595499@nixpkgs.nixlore.dev>
References: <595499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595499/commits/cbc5a268e1cb902d48d3cf8356c3cd01498e7494
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
