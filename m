From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlwg: 0.7.3 -> 0.7.4
Date: Wed, 01 Jul 2026 10:18:26 +0000
Message-ID: <537351.patch.7999dd971e7d@nixpkgs.nixlore.dev>
In-Reply-To: <537351@nixpkgs.nixlore.dev>
References: <537351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537351/commits/7999dd971e7d3c4acf206e1822af61a4746077e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlwg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tl/tlwg/package.nix b/pkgs/by-name/tl/tlwg/package.nix
index 8e73d0475fb2..b4c2728096a0 100644
--- a/pkgs/by-name/tl/tlwg/package.nix
+++ b/pkgs/by-name/tl/tlwg/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tlwg";
-  version = "0.7.3";
+  version = "0.7.4";
 
   src = fetchFromGitHub {
     owner = "tlwg";
     repo = "fonts-tlwg";
     rev = "v${finalAttrs.version}";
-    sha256 = "hWiH5KJnYTdcrm+Kzn9HUQry8ry3SKzjA6/0536kCLQ=";
+    sha256 = "sha256-suA6jdCgvvWjfHkQhPRE87jm4U/72Acb+U+/O1tDsbI=";
   };
 
   nativeBuildInputs = [
