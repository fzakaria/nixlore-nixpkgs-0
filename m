From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bws: add iamanaws as maintainer
Date: Sat, 16 May 2026 03:22:19 +0000
Message-ID: <520709.patch.c6c3f3eb744a@nixpkgs.nixlore.dev>
In-Reply-To: <520709@nixpkgs.nixlore.dev>
References: <520709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520709/commits/c6c3f3eb744a9c49b08d83657fff6dd01eab6a89
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bw/bws/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bw/bws/package.nix b/pkgs/by-name/bw/bws/package.nix
index 7811875b3f81..496caad3f474 100644
--- a/pkgs/by-name/bw/bws/package.nix
+++ b/pkgs/by-name/bw/bws/package.nix
@@ -67,6 +67,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://bitwarden.com/help/secrets-manager-cli/";
     license = lib.licenses.unfree; # BITWARDEN SOFTWARE DEVELOPMENT KIT LICENSE AGREEMENT
     mainProgram = "bws";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iamanaws ];
   };
 }
