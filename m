From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tt-rss-plugin-ff-instagram: Set gileri as maintainer
Date: Sun, 21 Dec 2025 20:34:36 +0000
Message-ID: <473074.patch.5cef82de0d34@nixpkgs.nixlore.dev>
In-Reply-To: <473074@nixpkgs.nixlore.dev>
References: <473074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473074/commits/5cef82de0d347d192bfb5783ac93fc514e3cc7fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 29411bde1eada55efaa6bd15b8f96d6a74cfddde)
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
