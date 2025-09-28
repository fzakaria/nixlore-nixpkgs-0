From: "seike" <seike@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] rpki-client: check syntax with treefmt
Date: Sun, 28 Sep 2025 14:15:25 +0000
Message-ID: <446920.patch.db58bb8745b7@nixpkgs.nixlore.dev>
In-Reply-To: <446920@nixpkgs.nixlore.dev>
References: <446920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446920/commits/db58bb8745b7f07c1cf80df2e11a1e64ed751814
X-GitHub-Login: seikeundso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpki-client/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/rp/rpki-client/package.nix b/pkgs/by-name/rp/rpki-client/package.nix
index 9ffb0cc26377..a230a80c4354 100644
--- a/pkgs/by-name/rp/rpki-client/package.nix
+++ b/pkgs/by-name/rp/rpki-client/package.nix
@@ -62,4 +62,3 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
   };
 }
-
