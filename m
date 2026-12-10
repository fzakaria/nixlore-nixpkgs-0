From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] rqlite: 10.8.1 -> 10.9.1
Date: Thu, 10 Dec 2026 17:36:04 +0000
Message-ID: <600436.patch.93bde8610c7d@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/93bde8610c7da7578c256a08ea60e746ee08eb6f
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rq/rqlite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rq/rqlite/package.nix b/pkgs/by-name/rq/rqlite/package.nix
index 694b1deca725..63caf36177d4 100644
--- a/pkgs/by-name/rq/rqlite/package.nix
+++ b/pkgs/by-name/rq/rqlite/package.nix
@@ -14,16 +14,16 @@ buildGo127Module (
     __structuredAttrs = true;
 
     pname = "rqlite";
-    version = "10.8.1";
+    version = "10.9.1";
 
     src = fetchFromGitHub {
       owner = "rqlite";
       repo = "rqlite";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-BID3EOe+dnMIeO+lfwI9a9Mtlv+oJpLxq7TbLguPQt8=";
+      hash = "sha256-74i8dbOdrSSU2OrHqYIr2p+ptN4Nqhfcl88agoN34R0=";
     };
 
-    vendorHash = "sha256-dVwJ3J8oB7P0Eyzos2sP7/qvf1GbNdLWZpqRO4lnPBc=";
+    vendorHash = "sha256-A4v0lzNRJSk5GX1Bti7fnDMATcvhNoVBFNfFPz0ACoQ=";
 
     subPackages = [
       "cmd/rqlite"
