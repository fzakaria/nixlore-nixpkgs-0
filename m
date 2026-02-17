From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcsc-tools: 1.7.3 -> 1.7.4
Date: Tue, 17 Feb 2026 04:13:43 +0000
Message-ID: <491270.patch.49eb62fe3339@nixpkgs.nixlore.dev>
In-Reply-To: <491270@nixpkgs.nixlore.dev>
References: <491270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491270/commits/49eb62fe33392f5e6c637383acdc92c7a78e65fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcsc-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pcsc-tools/package.nix b/pkgs/by-name/pc/pcsc-tools/package.nix
index 833a3ede87d2..e6f72c8e3333 100644
--- a/pkgs/by-name/pc/pcsc-tools/package.nix
+++ b/pkgs/by-name/pc/pcsc-tools/package.nix
@@ -27,13 +27,13 @@ assert systemdSupport -> dbusSupport;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pcsc-tools";
-  version = "1.7.3";
+  version = "1.7.4";
 
   src = fetchFromGitHub {
     owner = "LudovicRousseau";
     repo = "pcsc-tools";
     tag = finalAttrs.version;
-    hash = "sha256-pNTEiXAcT0NivDMIHGI+0VC9rKqLMc07yQB15mDWZhM=";
+    hash = "sha256-LSu+s/XcO4wM3Yvc1G/70ak+4KW+wKQ9dRm9Fdm+NsE=";
   };
 
   configureFlags = [
