From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] pigz: adopt
Date: Thu, 04 Jun 2026 20:17:31 +0000
Message-ID: <528109.patch.9cbc0b1da57c@nixpkgs.nixlore.dev>
In-Reply-To: <528109@nixpkgs.nixlore.dev>
References: <528109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528109/commits/9cbc0b1da57c4463cf8361e3ed88a9abf0036823
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pigz/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pigz/package.nix b/pkgs/by-name/pi/pigz/package.nix
index ed6c513cc5f1..099cea1f30b0 100644
--- a/pkgs/by-name/pi/pigz/package.nix
+++ b/pkgs/by-name/pi/pigz/package.nix
@@ -41,7 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.zlib.net/pigz/";
     description = "Parallel implementation of gzip for multi-core machines";
     mainProgram = "pigz";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      sandarukasa
+    ];
     license = lib.licenses.zlib;
     platforms = lib.platforms.unix;
   };
