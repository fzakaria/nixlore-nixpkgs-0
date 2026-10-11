From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: fix Darwin build
Date: Sun, 11 Oct 2026 15:48:22 +0000
Message-ID: <572863.patch.da5b133b13d2@nixpkgs.nixlore.dev>
In-Reply-To: <572863@nixpkgs.nixlore.dev>
References: <572863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572863/commits/da5b133b13d296da5241707724cf7329aa42ca4b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops!
---
 pkgs/by-name/ch/chatgpt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index eb068b2575ef..adb41649dc17 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -242,7 +242,7 @@ stdenv.mkDerivation (finalAttrs: {
       )}
   '';
 
-  dontStrip = true;
+  dontStrip = isLinux;
   dontPatchELF = isDarwin;
   dontPatchShebangs = isDarwin;
 
