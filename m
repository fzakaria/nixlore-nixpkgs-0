From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soft-serve: 0.11.0 -> 0.11.1
Date: Tue, 11 Nov 2025 20:25:27 +0000
Message-ID: <460761.patch.e23b7b3e2bec@nixpkgs.nixlore.dev>
In-Reply-To: <460761@nixpkgs.nixlore.dev>
References: <460761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460761/commits/e23b7b3e2bec24964ce880493717a49f05b10273
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/charmbracelet/soft-serve/releases/tag/v0.11.1
---
 pkgs/by-name/so/soft-serve/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/soft-serve/package.nix b/pkgs/by-name/so/soft-serve/package.nix
index da94b27f8806..9551b023fa07 100644
--- a/pkgs/by-name/so/soft-serve/package.nix
+++ b/pkgs/by-name/so/soft-serve/package.nix
@@ -8,15 +8,18 @@
   bash,
 }:
 
-buildGoModule rec {
+let
+  version = "0.11.1";
+in
+buildGoModule {
   pname = "soft-serve";
-  version = "0.11.0";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "soft-serve";
     rev = "v${version}";
-    hash = "sha256-qwUPRIOUFCsTuwRxFXSbGd3vwIwb8mEPlCX0em8OBBU=";
+    hash = "sha256-rWLjir4BqeLgwTGpumIoZ+No3bJyqeyrrNJ8da1Ivhg=";
   };
 
   vendorHash = "sha256-DBgVcbt2kejtEJSajJh6vS4feT3Lwm+KqUOks55iWIc=";
