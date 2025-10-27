From: "Ivet Galabova" <galabovaa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] highs: add maintainer galabovaa
Date: Mon, 27 Oct 2025 12:39:23 +0000
Message-ID: <456190.patch.a2d026d6e539@nixpkgs.nixlore.dev>
In-Reply-To: <456190@nixpkgs.nixlore.dev>
References: <456190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456190/commits/a2d026d6e5393b9fefac492c37ec449794d50c1b
X-GitHub-Login: galabovaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highs/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hi/highs/package.nix b/pkgs/by-name/hi/highs/package.nix
index 9fa7ecbaeb9a..de05d314776b 100644
--- a/pkgs/by-name/hi/highs/package.nix
+++ b/pkgs/by-name/hi/highs/package.nix
@@ -40,6 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.mit;
     platforms = platforms.all;
     mainProgram = "highs";
-    maintainers = with maintainers; [ silky ];
+    maintainers = with maintainers; [
+      galabovaa
+      silky
+    ];
   };
 })
