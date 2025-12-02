From: "Pomroka" <3210260+Pomroka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazecor: 1.7.0 -> 1.8.3
Date: Tue, 02 Dec 2025 15:12:37 +0000
Message-ID: <467161.patch.77261370c5b1@nixpkgs.nixlore.dev>
In-Reply-To: <467161@nixpkgs.nixlore.dev>
References: <467161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467161/commits/77261370c5b12c2acab74663e8ed7458892c14eb
X-GitHub-Login: Pomroka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Dygmalab/Bazecor/releases/tag/v1.8.3
---
 pkgs/by-name/ba/bazecor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bazecor/package.nix b/pkgs/by-name/ba/bazecor/package.nix
index 3c6298124ba8..62a80d461b6a 100644
--- a/pkgs/by-name/ba/bazecor/package.nix
+++ b/pkgs/by-name/ba/bazecor/package.nix
@@ -6,12 +6,12 @@
 }:
 let
   pname = "bazecor";
-  version = "1.7.0";
+  version = "1.8.3";
   src = appimageTools.extract {
     inherit pname version;
     src = fetchurl {
       url = "https://github.com/Dygmalab/Bazecor/releases/download/v${version}/Bazecor-${version}-x64.AppImage";
-      hash = "sha256-i+6EBgT8Fv3GN2qwnr+QH9mcDToeQvit52qRt30Y9sM=";
+      hash = "sha256-OAwHeLLbW+FlKeyxS+MCOTirHCvqZptiYXbeA3l4YJc=";
     };
 
     # Workaround for https://github.com/Dygmalab/Bazecor/issues/370
