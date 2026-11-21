From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmcl: 3.17.1 -> 3.17.2
Date: Sat, 21 Nov 2026 02:25:10 +0000
Message-ID: <591128.patch.5c4855c0ba43@nixpkgs.nixlore.dev>
In-Reply-To: <591128@nixpkgs.nixlore.dev>
References: <591128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591128/commits/5c4855c0ba430423f7f180f3fbba991439da77f1
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hmcl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index 8dd9eaf74f99..b0d60ca54d7d 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -51,13 +51,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hmcl";
-  version = "3.17.1";
+  version = "3.17.2";
 
   src = fetchurl {
     # HMCL has built-in keys, such as the Microsoft OAuth secret and the CurseForge API key.
     # See https://github.com/HMCL-dev/HMCL/blob/refs/tags/release-3.6.12/.github/workflows/gradle.yml#L26-L28
     url = "https://github.com/HMCL-dev/HMCL/releases/download/v${finalAttrs.version}/HMCL-${finalAttrs.version}.jar";
-    hash = "sha256-ZH7hixCtmE1rFdkW4OTnBV7hX1AC+gLwJd3FyENGZ94=";
+    hash = "sha256-APei1ZygYHnAr7RMu0a0l3XZziVfoh+aHm6jvecwHik=";
   };
 
   # - HMCL prompts users to download prebuilt Terracotta binary for
