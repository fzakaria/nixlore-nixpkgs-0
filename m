From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neowall: 0.9.0 -> 0.11.1
Date: Thu, 26 Nov 2026 13:12:47 +0000
Message-ID: <593619.patch.6989a1c647a5@nixpkgs.nixlore.dev>
In-Reply-To: <593619@nixpkgs.nixlore.dev>
References: <593619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593619/commits/6989a1c647a5b0202fed545404e99ea95bc507a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neowall/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neowall/package.nix b/pkgs/by-name/ne/neowall/package.nix
index 8f07c3bdb6a0..4924a1399389 100644
--- a/pkgs/by-name/ne/neowall/package.nix
+++ b/pkgs/by-name/ne/neowall/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "neowall";
-  version = "0.9.0";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "1ay1";
     repo = "neowall";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UNk9lHebHJAYfsugvtdhOpEXpfp/wLi6OnXRj+WEJ6w=";
+    hash = "sha256-5Gr/O+YIKuHoJlZuabUYzNp01AKS8KEAWrXOv9C1X30=";
   };
 
   nativeBuildInputs = [
