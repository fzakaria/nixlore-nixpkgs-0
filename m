From: "Jordan Christensen" <thebigjc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] raiderio-client: use appimageTools.extract instead of deprecated extractType2
Date: Sun, 13 Sep 2026 17:57:45 +0000
Message-ID: <562965.patch.806cb3de2eb5@nixpkgs.nixlore.dev>
In-Reply-To: <562965@nixpkgs.nixlore.dev>
References: <562965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562965/commits/806cb3de2eb5bfaa4afae6d82877762b8bcbc3b6
X-GitHub-Login: thebigjc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raiderio-client/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/raiderio-client/package.nix b/pkgs/by-name/ra/raiderio-client/package.nix
index b0eb1f45176e..429f1a9b5368 100644
--- a/pkgs/by-name/ra/raiderio-client/package.nix
+++ b/pkgs/by-name/ra/raiderio-client/package.nix
@@ -30,7 +30,7 @@ let
     inherit (source) hash;
   };
 
-  appimageContents = appimageTools.extractType2 {
+  appimageContents = appimageTools.extract {
     inherit pname version src;
   };
 in
