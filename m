From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] defuddle: 0.19.6 -> untagged-a48a23dbc4e902c144b3
Date: Mon, 23 Nov 2026 23:43:51 +0000
Message-ID: <592328.patch.6b0d7c0660ad@nixpkgs.nixlore.dev>
In-Reply-To: <592328@nixpkgs.nixlore.dev>
References: <592328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592328/commits/6b0d7c0660ad01d59dd9f55e9085ca0f7ff5d317
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defuddle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/defuddle/package.nix b/pkgs/by-name/de/defuddle/package.nix
index ee15ed766dea..2021c351c734 100644
--- a/pkgs/by-name/de/defuddle/package.nix
+++ b/pkgs/by-name/de/defuddle/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "defuddle";
-  version = "0.19.6";
+  version = "untagged-a48a23dbc4e902c144b3";
 
   src = fetchFromGitHub {
     owner = "kepano";
     repo = "defuddle";
     tag = version;
-    hash = "sha256-PmtS4ryoXapMaA0HAzdBaUl6dzeGnXa0rA0VLdC/VRQ=";
+    hash = "sha256-vBme4u+ZRXpnj/f9SFt1aBdfjUjVd7SJ58MAmmK81lE=";
   };
 
-  npmDepsHash = "sha256-Tr1GasXqqUEPMt6+fUjBatzymuaVjK49tsCw/ivtXCY=";
+  npmDepsHash = "sha256-yiXpFhoVGTK0GWoDF92X1TVt9gaBMhtie0zyuVMeqxM=";
 
   passthru.updateScript = nix-update-script { };
 
