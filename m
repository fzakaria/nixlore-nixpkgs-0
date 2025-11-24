From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] diction: add homepage
Date: Mon, 24 Nov 2025 19:35:30 +0000
Message-ID: <464671.patch.9cf4c63b8280@nixpkgs.nixlore.dev>
In-Reply-To: <464671@nixpkgs.nixlore.dev>
References: <464671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464671/commits/9cf4c63b82807ee8059c1c19b54273d2721219b0
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diction/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/di/diction/package.nix b/pkgs/by-name/di/diction/package.nix
index e6fb9f5d48bd..e398024ea7b1 100644
--- a/pkgs/by-name/di/diction/package.nix
+++ b/pkgs/by-name/di/diction/package.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation rec {
       characteristics of a document, including sentence length and other
       readability measures.
     '';
+    homepage = "https://www.moria.de/~michael/comp/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
   };
