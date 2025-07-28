From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tkimg: mark darwin badPlatform
Date: Mon, 28 Jul 2025 13:56:46 +0000
Message-ID: <429097.patch.e1f3c2b2f312@nixpkgs.nixlore.dev>
In-Reply-To: <429097@nixpkgs.nixlore.dev>
References: <429097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429097/commits/e1f3c2b2f312eb1e6b9b6f66c6cf045bcf7f804e
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix b/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
index f072975cb5a6..1212bc56d845 100644
--- a/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
@@ -34,5 +34,6 @@ tcl.mkTclDerivation rec {
     maintainers = with lib.maintainers; [ matthewcroughan ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
+    badPlatforms = lib.platforms.darwin;
   };
 }
