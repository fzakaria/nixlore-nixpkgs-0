From: "Bart Louwers" <bart@emeel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] art: fix homepage link
Date: Tue, 30 Dec 2025 08:40:39 +0000
Message-ID: <475254.patch.6f9e01e355ff@nixpkgs.nixlore.dev>
In-Reply-To: <475254@nixpkgs.nixlore.dev>
References: <475254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475254/commits/6f9e01e355ffa7446bbec30a7d0458323a362fc5
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/art/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index 92ac5803cffa..55bca1158da1 100644
--- a/pkgs/by-name/ar/art/package.nix
+++ b/pkgs/by-name/ar/art/package.nix
@@ -114,7 +114,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Raw converter based on RawTherapee";
-    homepage = "https://art.pixls.us";
+    homepage = "https://artraweditor.github.io";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ paperdigits ];
     mainProgram = "ART";
