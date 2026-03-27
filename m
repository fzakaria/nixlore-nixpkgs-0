From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] {libsForQt5,qt6Packages}.pyotherside: Set meta.platforms
Date: Fri, 27 Mar 2026 14:59:49 +0000
Message-ID: <504125.patch.ddfce04d9e94@nixpkgs.nixlore.dev>
In-Reply-To: <504125@nixpkgs.nixlore.dev>
References: <504125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504125/commits/ddfce04d9e943cfe86d70c206eb684250cc7ff03
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pyotherside/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/pyotherside/default.nix b/pkgs/development/libraries/pyotherside/default.nix
index a27be3b9908b..5e8ab41b8c65 100644
--- a/pkgs/development/libraries/pyotherside/default.nix
+++ b/pkgs/development/libraries/pyotherside/default.nix
@@ -75,5 +75,6 @@ stdenv.mkDerivation rec {
     homepage = "https://thp.io/2011/pyotherside/";
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.mic92 ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 }
