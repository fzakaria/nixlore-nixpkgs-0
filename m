From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] layerx: 1.6.2 -> 1.6.4
Date: Fri, 13 Nov 2026 09:27:05 +0000
Message-ID: <587575.patch.c302b81ac112@nixpkgs.nixlore.dev>
In-Reply-To: <587575@nixpkgs.nixlore.dev>
References: <587575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587575/commits/c302b81ac112abc52ab6e6b3dbb5a5b841af09f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/layerx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/layerx/package.nix b/pkgs/by-name/la/layerx/package.nix
index c12ee663f415..a95b68b79832 100644
--- a/pkgs/by-name/la/layerx/package.nix
+++ b/pkgs/by-name/la/layerx/package.nix
@@ -10,17 +10,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "layerx";
-  version = "1.6.2";
+  version = "1.6.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "deveshctl";
     repo = "layerx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7E27ld6nrfJFLjsWF/LwaR224nyQysH+h0Z3gBkxH4g=";
+    hash = "sha256-JHp6LAE/e63jHPxuSSi2qdrXyLuQEr+8BQq+O0Fi1To=";
   };
 
-  vendorHash = "sha256-xTq1p7/0puYIGgTX4eCsDwLNdN+6KqAsNLWqeOlWqXE=";
+  vendorHash = "sha256-j79xFXZ5TsjaTs8WJfmiWDf3tIX0mrxLOmkZjl7NewM=";
 
   ldflags = [
     "-s"
