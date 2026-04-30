From: "Thierry Hammer" <thierry.hammer@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] john: add therealhammer to maintainerlist
Date: Thu, 30 Apr 2026 18:29:20 +0000
Message-ID: <515122.patch.6130d0b14125@nixpkgs.nixlore.dev>
In-Reply-To: <515122@nixpkgs.nixlore.dev>
References: <515122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515122/commits/6130d0b14125cd3b939580702f7ba44e43bfb9b1
X-GitHub-Login: therealhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/john/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index 9b57e0540461..c3270044195f 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -142,6 +142,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/openwall/john/";
     maintainers = with lib.maintainers; [
       cherrykitten
+      therealhammer
     ];
     platforms = lib.platforms.unix;
   };
