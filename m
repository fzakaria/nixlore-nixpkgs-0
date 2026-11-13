From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mp4v2: add connor-grady as maintainer
Date: Fri, 13 Nov 2026 08:13:47 +0000
Message-ID: <587556.patch.e93a8bb53232@nixpkgs.nixlore.dev>
In-Reply-To: <587556@nixpkgs.nixlore.dev>
References: <587556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587556/commits/e93a8bb532324f83cf406362938eed4f13b34fcb
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mp4v2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mp4v2/package.nix b/pkgs/by-name/mp/mp4v2/package.nix
index b7783192c615..81d8b94381da 100644
--- a/pkgs/by-name/mp/mp4v2/package.nix
+++ b/pkgs/by-name/mp/mp4v2/package.nix
@@ -31,7 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
       This container format is derived from Apple's QuickTime format.
     '';
     homepage = "https://github.com/TechSmith/mp4v2";
-    maintainers = [ lib.maintainers.Anton-Latukha ];
+    maintainers = with lib.maintainers; [
+      Anton-Latukha
+      connor-grady
+    ];
     platforms = lib.platforms.unix;
     license = lib.licenses.mpl11;
   };
