From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimble: 0.26.2 -> 0.28.0
Date: Thu, 03 Dec 2026 22:20:02 +0000
Message-ID: <597234.patch.a20891e8f080@nixpkgs.nixlore.dev>
In-Reply-To: <597234@nixpkgs.nixlore.dev>
References: <597234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597234/commits/a20891e8f080f66e71ada5a033587fcb470f6b0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimble/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
index 05aacaebca57..95d404fdbe5b 100644
--- a/pkgs/by-name/ni/nimble/package.nix
+++ b/pkgs/by-name/ni/nimble/package.nix
@@ -12,13 +12,13 @@
 buildNimPackage (finalAttrs: {
 
   pname = "nimble";
-  version = "0.26.2";
+  version = "0.28.0";
 
   src = fetchFromGitHub {
     owner = "nim-lang";
     repo = "nimble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mxr2PdER6Nca2UK3vlMjiShWPsswX9d93OKU7rcILnI=";
+    hash = "sha256-etfX6IA32QTbklyD09hPefwAtG4UW256hHZnZpEIGHQ=";
     fetchSubmodules = true;
   };
 
