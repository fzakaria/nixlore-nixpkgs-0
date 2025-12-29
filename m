From: "Shozikan" <142514207+Youwes09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Change platform from unix to linux
Date: Mon, 29 Dec 2025 05:06:38 +0000
Message-ID: <474965.patch.9a3959a8baf8@nixpkgs.nixlore.dev>
In-Reply-To: <474965@nixpkgs.nixlore.dev>
References: <474965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474965/commits/9a3959a8baf8df1af31886dc501396a1fb540526
X-GitHub-Login: Youwes09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/packmol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/packmol/package.nix b/pkgs/by-name/pa/packmol/package.nix
index 38a0d578c9e1..80e11b2bc470 100644
--- a/pkgs/by-name/pa/packmol/package.nix
+++ b/pkgs/by-name/pa/packmol/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     homepage = "https://m3g.github.io/packmol/";
     license = licenses.mit;
     maintainers = [ Youwes09 ];
-    platforms = platforms.unix;
+    platforms = platforms.linux;
     mainProgram = "packmol";
   };
-}
\ No newline at end of file
+}
