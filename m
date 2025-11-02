From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tt-rss-plugin-ff-instagram: Set gileri as maintainer
Date: Sun, 02 Nov 2025 19:36:33 +0000
Message-ID: <457887.patch.29411bde1ead@nixpkgs.nixlore.dev>
In-Reply-To: <457887@nixpkgs.nixlore.dev>
References: <457887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457887/commits/29411bde1eada55efaa6bd15b8f96d6a74cfddde
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix b/pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix
index 6fcbd0a1b5ca..cdae35b9baff 100644
--- a/pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix
+++ b/pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
     '';
     license = licenses.agpl3Plus;
     homepage = "https://github.com/wltb/ff_instagram";
-    maintainers = with maintainers; [ das_j ];
+    maintainers = with maintainers; [ gileri ];
     platforms = platforms.all;
   };
 }
