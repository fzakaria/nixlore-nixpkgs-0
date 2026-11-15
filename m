From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waytator: 1.5.1 -> 1.6.0
Date: Sun, 15 Nov 2026 18:45:13 +0000
Message-ID: <588699.patch.a11dd3a77510@nixpkgs.nixlore.dev>
In-Reply-To: <588699@nixpkgs.nixlore.dev>
References: <588699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588699/commits/a11dd3a7751051d3ca41a2ceac29b2044ba80eb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waytator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waytator/package.nix b/pkgs/by-name/wa/waytator/package.nix
index 92ad8474a348..af7e649bf3a9 100644
--- a/pkgs/by-name/wa/waytator/package.nix
+++ b/pkgs/by-name/wa/waytator/package.nix
@@ -28,7 +28,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "waytator";
-  version = "1.5.1";
+  version = "1.6.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "faetalize";
     repo = "waytator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yzHS4Xy6FgVEqx4zDkr1OXQRz6xht7ILkjKUnsaXm/E=";
+    hash = "sha256-u4YP5zX1pMw5Efa6b/pmcLhXNB5UbCj1gNyCDialTTU=";
   };
 
   depsBuildBuild = [ pkg-config ];
