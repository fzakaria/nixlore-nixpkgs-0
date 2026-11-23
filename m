From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncpack: 15.3.3 -> 15.3.4
Date: Mon, 23 Nov 2026 00:40:21 +0000
Message-ID: <591920.patch.dbbc42b52512@nixpkgs.nixlore.dev>
In-Reply-To: <591920@nixpkgs.nixlore.dev>
References: <591920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591920/commits/dbbc42b52512901a83da6d096fb346e4876604a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncpack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syncpack/package.nix b/pkgs/by-name/sy/syncpack/package.nix
index ae7cc5546de4..6b5a5827892f 100644
--- a/pkgs/by-name/sy/syncpack/package.nix
+++ b/pkgs/by-name/sy/syncpack/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "syncpack";
-  version = "15.3.3";
+  version = "15.3.4";
 
   src = fetchFromGitHub {
     owner = "JamieMason";
     repo = "syncpack";
     tag = finalAttrs.version;
-    hash = "sha256-njA6NMIoY38Ej/ymZIVcCVVkM+tPFrDmXWXrDXlYUdw=";
+    hash = "sha256-uv/iBwtE5g0xBZ6KcsYs3QlekW8ONUjmd1lJ18NMQe4=";
   };
 
-  cargoHash = "sha256-phBgKoFHyqXRwf+aTuy/cwiBr1rKuERFrXuWJQKl7+4=";
+  cargoHash = "sha256-zfMeMqzdpvTmObjoFSh8M9CB0ODdnr2+2AFmqjp/NEM=";
 
   __structuredAttrs = true;
 
