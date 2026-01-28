From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pgpool: add anthonyroussel to maintainers
Date: Wed, 28 Jan 2026 23:43:57 +0000
Message-ID: <484902.patch.d75886a396a1@nixpkgs.nixlore.dev>
In-Reply-To: <484902@nixpkgs.nixlore.dev>
References: <484902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484902/commits/d75886a396a1101e06e769a1f78d8ff3fc03fb2f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgpool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pg/pgpool/package.nix b/pkgs/by-name/pg/pgpool/package.nix
index bb748758187b..b385cb2da582 100644
--- a/pkgs/by-name/pg/pgpool/package.nix
+++ b/pkgs/by-name/pg/pgpool/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     }.html";
     license = lib.licenses.free;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ anthonyroussel ];
     mainProgram = "pgpool";
   };
 })
