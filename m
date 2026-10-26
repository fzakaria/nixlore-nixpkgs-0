From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb-mcp-server: 0.2.0 -> 0.3.0
Date: Mon, 26 Oct 2026 23:59:23 +0000
Message-ID: <579445.patch.b55611f2a34d@nixpkgs.nixlore.dev>
In-Reply-To: <579445@nixpkgs.nixlore.dev>
References: <579445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579445/commits/b55611f2a34df16c27c6cf2e460048f1f6501cb9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/influxdb-mcp-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/influxdb-mcp-server/package.nix b/pkgs/by-name/in/influxdb-mcp-server/package.nix
index de20451f0e11..d52010497701 100644
--- a/pkgs/by-name/in/influxdb-mcp-server/package.nix
+++ b/pkgs/by-name/in/influxdb-mcp-server/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "influxdb-mcp-server";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "idoru";
     repo = "influxdb-mcp-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9JDEAKCgEyhnWxYLomnYU/mazBnDsbb2va9x+cIsgOQ=";
+    hash = "sha256-NhriEWGByyaePcxeRE0+dPxpgYSfRj2Z5FodC956y+E=";
   };
 
-  npmDepsHash = "sha256-83jchkTARy4DxuQmBd5VorWrrQrQccq9lIggAQSk2yE=";
+  npmDepsHash = "sha256-tdHNWu7zCN28OKnCBbnfe/Bb2btFdXYtplAllA6ZpGo=";
 
   dontNpmBuild = true;
 
