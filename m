From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell2http: 1.17.0 -> 1.18.0
Date: Mon, 12 Oct 2026 00:47:07 +0000
Message-ID: <573033.patch.d9e05686ecac@nixpkgs.nixlore.dev>
In-Reply-To: <573033@nixpkgs.nixlore.dev>
References: <573033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573033/commits/d9e05686ecac00e0158ab82802f95a424ca7cd7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shell2http/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shell2http/package.nix b/pkgs/by-name/sh/shell2http/package.nix
index 8458fbb8b2e9..236d40ec8ce6 100644
--- a/pkgs/by-name/sh/shell2http/package.nix
+++ b/pkgs/by-name/sh/shell2http/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "shell2http";
-  version = "1.17.0";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "msoap";
     repo = "shell2http";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-CU7ENLx5C1qCO1f9m0fl/AmUzmtmj6IjMlx9WNqAnS0=";
+    hash = "sha256-jurZHeZeocHAZdsQ6q/XNfyNq1tu3EfOZ752fXGHR2Q=";
   };
 
-  vendorHash = "sha256-K/0ictKvX0sl/5hFDKjTkpGMze0x9fJA98RXNsep+DM=";
+  vendorHash = "sha256-bksh6Kwya5kX3c6k7PtMyc560qsUKXJm4vgH3hqlPyQ=";
 
   nativeBuildInputs = [
     installShellFiles
