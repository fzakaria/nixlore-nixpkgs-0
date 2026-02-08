From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify-qt: 4.0.1 -> 4.0.2
Date: Sun, 08 Feb 2026 00:42:29 +0000
Message-ID: <488149.patch.2964492fa929@nixpkgs.nixlore.dev>
In-Reply-To: <488149@nixpkgs.nixlore.dev>
References: <488149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488149/commits/2964492fa9296fb24428cfb2f8d19cfc0ee3eb26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify-qt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spotify-qt/package.nix b/pkgs/by-name/sp/spotify-qt/package.nix
index 95829d972ec2..94b4c079e460 100644
--- a/pkgs/by-name/sp/spotify-qt/package.nix
+++ b/pkgs/by-name/sp/spotify-qt/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spotify-qt";
-  version = "4.0.1";
+  version = "4.0.2";
 
   src = fetchFromGitHub {
     owner = "kraxarn";
     repo = "spotify-qt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R6ucuQdntc1OxDCV8jDAlyjAo/393HN7fjRJH70OdNs=";
+    hash = "sha256-GItr7Zxc6qzuB64UvfPB4wEzhts7E61oBN+re/M8jU4=";
   };
 
   postPatch = ''
