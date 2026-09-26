From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] fio: fix homepage
Date: Sat, 26 Sep 2026 10:25:09 +0000
Message-ID: <567137.patch.91a3aa18456c@nixpkgs.nixlore.dev>
In-Reply-To: <567137@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137/commits/91a3aa18456cb5d444487fef9ac97501bb6be645
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fio/package.nix b/pkgs/by-name/fi/fio/package.nix
index 0756eee8929e..fa00801749f5 100644
--- a/pkgs/by-name/fi/fio/package.nix
+++ b/pkgs/by-name/fi/fio/package.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     changelog = "https://github.com/axboe/fio/releases/tag/${finalAttrs.src.tag}";
     description = "Flexible IO Tester - an IO benchmark tool";
-    homepage = "https://git.kernel.dk/cgit/fio/";
+    homepage = "https://github.com/axboe/fio";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
   };
