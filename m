From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] seamly2d: fix homepage
Date: Sat, 26 Sep 2026 10:20:42 +0000
Message-ID: <567133.patch.4699ae7c36d3@nixpkgs.nixlore.dev>
In-Reply-To: <567133@nixpkgs.nixlore.dev>
References: <567133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567133/commits/4699ae7c36d322cbf59ea7e30cf1672436b6822e
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seamly2d/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/seamly2d/package.nix b/pkgs/by-name/se/seamly2d/package.nix
index 1084c0b480b5..88c4c1a12b21 100644
--- a/pkgs/by-name/se/seamly2d/package.nix
+++ b/pkgs/by-name/se/seamly2d/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Open source patternmaking software";
-    homepage = "https://seamly.net/";
+    homepage = "https://seamly.io/";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ WhittlesJr ];
