From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lnreader: 1.0 -> 2.0
Date: Fri, 20 Mar 2026 01:45:48 +0000
Message-ID: <501496.patch.d12153f2a1c5@nixpkgs.nixlore.dev>
In-Reply-To: <501496@nixpkgs.nixlore.dev>
References: <501496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501496/commits/d12153f2a1c5bbc0a56461af46280e0938142d5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lnreader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ln/lnreader/package.nix b/pkgs/by-name/ln/lnreader/package.nix
index 06cf04be4fb1..127b39499d76 100644
--- a/pkgs/by-name/ln/lnreader/package.nix
+++ b/pkgs/by-name/ln/lnreader/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "lnreader";
-  version = "1.0";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "Yujonpradhananga";
     repo = "CLI-PDF-EPUB-reader";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-JeVS0wnShlD4+UfnMsuHMYi6R7pse4Gvh0PdREwmG6k=";
+    hash = "sha256-TvfSauT9UWjQjkzQtepEVyxm/LaiCANmxMtVmjiw8kI=";
   };
 
-  vendorHash = "sha256-66rqTJeV6u4aVciifp41n2onx81w9KE0PGYHlVwsl54=";
+  vendorHash = "sha256-LCIv135ywuq494hZbrKdbqkGPSsSlSkVQ9hCE8i7www=";
 
   nativeBuildInputs = [
     pkg-config
