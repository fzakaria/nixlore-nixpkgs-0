From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openroad: removed unused pcre dependency
Date: Sun, 28 Jun 2026 16:10:48 +0000
Message-ID: <536353.patch.555349c5d239@nixpkgs.nixlore.dev>
In-Reply-To: <536353@nixpkgs.nixlore.dev>
References: <536353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536353/commits/555349c5d2395bc14720272ba1cc172d6ddf58c8
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openroad/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
index 295af9848ab8..31f216021bce 100644
--- a/pkgs/by-name/op/openroad/package.nix
+++ b/pkgs/by-name/op/openroad/package.nix
@@ -29,7 +29,6 @@
   lemon-graph,
   libjpeg,
   or-tools,
-  pcre,
   python3,
   re2,
   readline,
@@ -82,7 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     libsForQt5.qtdeclarative
     libsForQt5.qtsvg
     or-tools
-    pcre
     python3
     re2
     readline
