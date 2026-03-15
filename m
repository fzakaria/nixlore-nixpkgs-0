From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revanced-cli: 5.0.1 -> 6.0.0
Date: Sun, 15 Mar 2026 04:24:42 +0000
Message-ID: <499987.patch.d558a5fcd0b3@nixpkgs.nixlore.dev>
In-Reply-To: <499987@nixpkgs.nixlore.dev>
References: <499987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499987/commits/d558a5fcd0b3817c83f7cc8b323419b627e432e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revanced-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/revanced-cli/package.nix b/pkgs/by-name/re/revanced-cli/package.nix
index f260c2e80c13..791be6d2e9e7 100644
--- a/pkgs/by-name/re/revanced-cli/package.nix
+++ b/pkgs/by-name/re/revanced-cli/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "revanced-cli";
-  version = "5.0.1";
+  version = "6.0.0";
 
   src = fetchurl {
     url = "https://github.com/revanced/revanced-cli/releases/download/v${finalAttrs.version}/revanced-cli-${finalAttrs.version}-all.jar";
-    hash = "sha256-tq+DSWAPVupR2W1Jqk0vKI4ox5zWSTSbpwyLcs4EXa8=";
+    hash = "sha256-wlVJvBfVnS65T6X4bmDpt3oCdyyoj3BQ+PEnb5I6mVg=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
