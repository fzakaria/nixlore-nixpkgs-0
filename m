From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rare: add maintainer iedame
Date: Sat, 11 Oct 2025 22:48:01 +0000
Message-ID: <451165.patch.8174cdfdc130@nixpkgs.nixlore.dev>
In-Reply-To: <451165@nixpkgs.nixlore.dev>
References: <451165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451165/commits/8174cdfdc130173c9ad09dfad618b70f92767c99
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rare/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rare/package.nix b/pkgs/by-name/ra/rare/package.nix
index 17946ca8e507..c4579d0b4047 100644
--- a/pkgs/by-name/ra/rare/package.nix
+++ b/pkgs/by-name/ra/rare/package.nix
@@ -56,7 +56,7 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "GUI for Legendary, an Epic Games Launcher open source alternative";
     homepage = "https://github.com/RareDevs/Rare";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     mainProgram = "rare";
