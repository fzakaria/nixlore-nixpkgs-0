From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs-lib/formats: use buildPackages for json2x
Date: Sat, 30 May 2026 04:19:13 +0000
Message-ID: <525835.patch.1859a1a77cec@nixpkgs.nixlore.dev>
In-Reply-To: <525835@nixpkgs.nixlore.dev>
References: <525835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525835/commits/1859a1a77cec03ea37fade359b489a8bb8ab4b33
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index afeed91669bf..879b233bb670 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -82,7 +82,7 @@ let
       ;
   };
 
-  json2x = pkgs.callPackage ./formats/json2x/package.nix { };
+  json2x = pkgs.buildPackages.callPackage ./formats/json2x/package.nix { };
 in
 optionalAttrs allowAliases aliases
 // rec {
