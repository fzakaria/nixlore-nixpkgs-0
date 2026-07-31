From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verapdf: 1.30.1 -> 1.30.2
Date: Fri, 31 Jul 2026 09:31:21 +0000
Message-ID: <547695.patch.7f8ee5a8896b@nixpkgs.nixlore.dev>
In-Reply-To: <547695@nixpkgs.nixlore.dev>
References: <547695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547695/commits/7f8ee5a8896bd32225b471fd4686fbbfedd2935c
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/veraPDF/veraPDF-library/releases/tag/v1.30.2
---
 pkgs/by-name/ve/verapdf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/verapdf/package.nix b/pkgs/by-name/ve/verapdf/package.nix
index 2cb5874cc115..893fe71cacb0 100644
--- a/pkgs/by-name/ve/verapdf/package.nix
+++ b/pkgs/by-name/ve/verapdf/package.nix
@@ -13,7 +13,7 @@
 }:
 maven.buildMavenPackage rec {
   pname = "verapdf" + lib.optionalString (withGui && !withCli) "-gui";
-  version = "1.30.1";
+  version = "1.30.2";
   __structuredAttrs = true;
 
   mvnParameters =
@@ -32,12 +32,12 @@ maven.buildMavenPackage rec {
     owner = "veraPDF";
     repo = "veraPDF-apps";
     tag = "v${version}";
-    hash = "sha256-IoQbAYEUJuK5FxGSxiLfcn5X1KOJca70hu4cMaYXfmw=";
+    hash = "sha256-gYSHo0QLDlBNgDi5GFYsT+D2Toud754iAgRxXEQXPhI=";
   };
 
   patches = [ ./stable-maven-plugins.patch ];
 
-  mvnHash = "sha256-hY+zPuSujMr3RntuLOZVEN8GN4n8201+S5OYvwB1+j4=";
+  mvnHash = "sha256-wfIg6yVmcOiuEphcI5bgEutNi7wZSRWkF8TL2jPCE4c=";
 
   strictDeps = true;
 
