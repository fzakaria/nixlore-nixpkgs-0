From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fend: swap openssl for aws-lc
Date: Thu, 29 Oct 2026 17:15:19 +0000
Message-ID: <580599.patch.c4fde1da20e4@nixpkgs.nixlore.dev>
In-Reply-To: <580599@nixpkgs.nixlore.dev>
References: <580599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580599/commits/c4fde1da20e45d0f197627382145c559edba1e98
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fend/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/fend/package.nix b/pkgs/by-name/fe/fend/package.nix
index 0ec32f02ec35..c0e5f42b4e5a 100644
--- a/pkgs/by-name/fe/fend/package.nix
+++ b/pkgs/by-name/fe/fend/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
   pandoc,
   pkg-config,
-  openssl,
+  aws-lc,
   installShellFiles,
   copyDesktopItems,
   makeDesktopItem,
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     pkg-config
-    openssl
+    aws-lc
   ];
 
   postBuild = ''
