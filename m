From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fdk_aac: 2.0.3 -> 3.0.0
Date: Mon, 12 Oct 2026 00:40:05 +0000
Message-ID: <573030.patch.8df100a531be@nixpkgs.nixlore.dev>
In-Reply-To: <573030@nixpkgs.nixlore.dev>
References: <573030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573030/commits/8df100a531beedf73dc7957ff4d092839cb3892f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdk_aac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fd/fdk_aac/package.nix b/pkgs/by-name/fd/fdk_aac/package.nix
index 3b4f956199e4..842ae140c313 100644
--- a/pkgs/by-name/fd/fdk_aac/package.nix
+++ b/pkgs/by-name/fd/fdk_aac/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fdk-aac";
-  version = "2.0.3";
+  version = "3.0.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/opencore-amr/fdk-aac/fdk-aac-${finalAttrs.version}.tar.gz";
-    hash = "sha256-gptrie7zgkCc2mhX/YKvhPq7Y0F7CO3p6npVP4Ect54=";
+    hash = "sha256-cLlYV7lY+495RIkweoeEXd5MwfzqBg8/KfQOSy/hbII=";
   };
 
   outputs = [
