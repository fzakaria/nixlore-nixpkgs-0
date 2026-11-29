From: "Ameer Taweel" <ameertaweel2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libstatgrab: add ameer to maintainers
Date: Sun, 29 Nov 2026 19:57:47 +0000
Message-ID: <595196.patch.18760a075082@nixpkgs.nixlore.dev>
In-Reply-To: <595196@nixpkgs.nixlore.dev>
References: <595196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595196/commits/18760a07508201310b869f6082cc8350bc83099c
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libstatgrab/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libstatgrab/package.nix b/pkgs/by-name/li/libstatgrab/package.nix
index fa1662962ffc..e887756d4a24 100644
--- a/pkgs/by-name/li/libstatgrab/package.nix
+++ b/pkgs/by-name/li/libstatgrab/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://www.i-scream.org/libstatgrab/";
     description = "Library that provides cross platforms access to statistics about the running system";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.ameer ];
     license = lib.licenses.gpl2;
     platforms = lib.platforms.unix;
   };
