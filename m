From: "Yohann Boniface" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] filterpath: add eveeifyeve as maintainer
Date: Sat, 03 Jan 2026 02:27:11 +0000
Message-ID: <476477.patch.cacaf6d7b154@nixpkgs.nixlore.dev>
In-Reply-To: <476477@nixpkgs.nixlore.dev>
References: <476477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476477/commits/cacaf6d7b154d25d3f84cd32a217dc8cd5a42e38
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Eveeifyeve <88671402+Eveeifyeve@users.noreply.github.com>
---
 pkgs/by-name/fi/filterpath/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/filterpath/package.nix b/pkgs/by-name/fi/filterpath/package.nix
index 291604b5eb81..15fdd558162a 100644
--- a/pkgs/by-name/fi/filterpath/package.nix
+++ b/pkgs/by-name/fi/filterpath/package.nix
@@ -25,7 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Sigmanificient/filterpath";
     description = "Retrieve a valid path from a messy piped line";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ sigmanificient ];
+    maintainers = with lib.maintainers; [
+      sigmanificient
+      eveeifyeve # Darwin
+    ];
     mainProgram = "filterpath";
     platforms = lib.platforms.unix;
   };
