From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yarg: add changelog
Date: Thu, 14 Aug 2025 22:32:32 +0000
Message-ID: <433808.patch.35c2b39624b4@nixpkgs.nixlore.dev>
In-Reply-To: <433808@nixpkgs.nixlore.dev>
References: <433808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433808/commits/35c2b39624b418e33f37954ca0bbc84e0c12c802
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ya/yarg/package.nix b/pkgs/by-name/ya/yarg/package.nix
index e5d217bae274..0f3ee5d508a1 100644
--- a/pkgs/by-name/ya/yarg/package.nix
+++ b/pkgs/by-name/ya/yarg/package.nix
@@ -119,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "Free, open-source, plastic guitar game";
     homepage = "https://yarg.in";
+    changelog = "https://github.com/YARC-Official/YARG/releases/tag/v${finalAttrs.version}";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ kira-bruneau ];
     platforms = [ "x86_64-linux" ];
