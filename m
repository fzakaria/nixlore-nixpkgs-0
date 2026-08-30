From: "Dalton Caron" <dpcaron99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cjson: enable windows cross compilation
Date: Sun, 30 Aug 2026 08:23:58 +0000
Message-ID: <557929.patch.8ff2fdb07ff9@nixpkgs.nixlore.dev>
In-Reply-To: <557929@nixpkgs.nixlore.dev>
References: <557929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557929/commits/8ff2fdb07ff9a1603c10d3c95779c97c516f3c0d
X-GitHub-Login: Dolphindalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cj/cjson/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cj/cjson/package.nix b/pkgs/by-name/cj/cjson/package.nix
index e9bb7894f2b8..ce4b9977ff52 100644
--- a/pkgs/by-name/cj/cjson/package.nix
+++ b/pkgs/by-name/cj/cjson/package.nix
@@ -46,6 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Ultralightweight JSON parser in ANSI C";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.matthiasbeyer ];
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.windows ++ lib.platforms.unix;
   };
 })
