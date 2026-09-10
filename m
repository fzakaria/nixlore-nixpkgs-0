From: "Jade Lynn Masker" <donottellmetonottellyou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] legendsviewer-next: 1.2.5 -> 1.3.0
Date: Thu, 10 Sep 2026 01:24:34 +0000
Message-ID: <561778.patch.feb4777e1761@nixpkgs.nixlore.dev>
In-Reply-To: <561778@nixpkgs.nixlore.dev>
References: <561778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561778/commits/feb4777e1761a1c8a053efcc1f7cadf7c472bcc7
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 99550290a056e1e6ad5e6f988fa6fc39b1181c18)
---
 pkgs/by-name/le/legendsviewer-next/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/legendsviewer-next/package.nix b/pkgs/by-name/le/legendsviewer-next/package.nix
index 96e4eeff46a2..793e7443719f 100644
--- a/pkgs/by-name/le/legendsviewer-next/package.nix
+++ b/pkgs/by-name/le/legendsviewer-next/package.nix
@@ -13,13 +13,13 @@
   nix-update-script,
 }:
 let
-  version = "1.2.5";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "Kromtec";
     repo = "LegendsViewer-Next";
     tag = "v${version}";
-    hash = "sha256-R84y+QdLiEoVTo+z3jaql8m2rg2nbX9aXa2m8JiYAzU=";
+    hash = "sha256-NfNCWRN54NHbTDGcZDqd4PGFUudh14jhZYaYBL4jPc0=";
   };
 
   patches' = patches ++ [ ./remove-npm-frontend.patch ];
