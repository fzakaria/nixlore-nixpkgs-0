From: "sshine" <simon@simonshine.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terranix: add sshine as maintainer
Date: Thu, 11 Sep 2025 22:12:00 +0000
Message-ID: <442211.patch.d8b62ae92f60@nixpkgs.nixlore.dev>
In-Reply-To: <442211@nixpkgs.nixlore.dev>
References: <442211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442211/commits/d8b62ae92f60a8c53574893acecbf34f5b613c6b
X-GitHub-Login: sshine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This follows becoming a maintainer:
- terranix/terranix#122

in order to make future releases.
---
 pkgs/by-name/te/terranix/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terranix/package.nix b/pkgs/by-name/te/terranix/package.nix
index 65f1d715154c..bdac8d56c672 100644
--- a/pkgs/by-name/te/terranix/package.nix
+++ b/pkgs/by-name/te/terranix/package.nix
@@ -38,6 +38,9 @@ stdenv.mkDerivation rec {
     homepage = "https://terranix.org";
     license = licenses.gpl3;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ mrVanDalo ];
+    maintainers = with maintainers; [
+      mrVanDalo
+      sshine
+    ];
   };
 }
