From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] akkoma-fe: add yuka to maintainers
Date: Wed, 23 Sep 2026 17:14:13 +0000
Message-ID: <566270.patch.35768bfc1c55@nixpkgs.nixlore.dev>
In-Reply-To: <566270@nixpkgs.nixlore.dev>
References: <566270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566270/commits/35768bfc1c55b8c1cf8a7c46a27e0e1bf55399cd
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ak/akkoma-fe/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ak/akkoma-fe/package.nix b/pkgs/by-name/ak/akkoma-fe/package.nix
index abda42fe4d23..ae489ed7dcc4 100644
--- a/pkgs/by-name/ak/akkoma-fe/package.nix
+++ b/pkgs/by-name/ak/akkoma-fe/package.nix
@@ -70,6 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Frontend for Akkoma";
     homepage = "https://akkoma.dev/AkkomaGang/akkoma-fe/";
     license = lib.licenses.agpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ yuka ];
   };
 })
