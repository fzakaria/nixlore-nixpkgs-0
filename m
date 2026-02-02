From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gef: 2025.01 -> 2026.01
Date: Mon, 02 Feb 2026 07:18:44 +0000
Message-ID: <486181.patch.989343cd8b0f@nixpkgs.nixlore.dev>
In-Reply-To: <486181@nixpkgs.nixlore.dev>
References: <486181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486181/commits/989343cd8b0fc56507ead003535f7139f44e7e45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gef/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gef/package.nix b/pkgs/by-name/ge/gef/package.nix
index ee5b1b03cb39..ca500bd270ec 100644
--- a/pkgs/by-name/ge/gef/package.nix
+++ b/pkgs/by-name/ge/gef/package.nix
@@ -25,13 +25,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gef";
-  version = "2025.01";
+  version = "2026.01";
 
   src = fetchFromGitHub {
     owner = "hugsy";
     repo = "gef";
     rev = finalAttrs.version;
-    sha256 = "sha256-JM9zH1wWEdjpBafnxMIFtePjXWf3UOXhBSWZCXEOzKw=";
+    sha256 = "sha256-KHPX4mGo+yy56Rmjd5yx8U5doXrACV2/ZCh+NeQxB0Y=";
   };
 
   dontBuild = true;
