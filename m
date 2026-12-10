From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dasel: 3.11.2 -> 3.12.0
Date: Thu, 10 Dec 2026 01:55:37 +0000
Message-ID: <600122.patch.db344adbbbcd@nixpkgs.nixlore.dev>
In-Reply-To: <600122@nixpkgs.nixlore.dev>
References: <600122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600122/commits/db344adbbbcd8f2c4e3a36f137f191d7978bd9d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dasel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/dasel/package.nix b/pkgs/by-name/da/dasel/package.nix
index ea328179b371..8e1fcd466870 100644
--- a/pkgs/by-name/da/dasel/package.nix
+++ b/pkgs/by-name/da/dasel/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dasel";
-  version = "3.11.2";
+  version = "3.12.0";
 
   src = fetchFromGitHub {
     owner = "TomWright";
     repo = "dasel";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-F7oNs65AsokIgYjaPqgSbtsZ5JwSFJ/A6Edm+LzQqgU=";
+    hash = "sha256-KivooQ5FsYKV8EVGLkpA4lstXnthB8i5SarsiPfyfa0=";
   };
 
-  vendorHash = "sha256-oqGUHPnfCxgUTueB1zEJ8/h0L+2oxoVQHI+oJm3HcPo=";
+  vendorHash = "sha256-yLolnDsmTK4rhSyuivSh4A3aCPpN7E5RgP8zP+6ip5w=";
 
   ldflags = [
     "-s"
