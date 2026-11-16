From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifm-web: 4.1.2 -> 4.2.1
Date: Mon, 16 Nov 2026 02:02:32 +0000
Message-ID: <588849.patch.55e4ce009a62@nixpkgs.nixlore.dev>
In-Reply-To: <588849@nixpkgs.nixlore.dev>
References: <588849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588849/commits/55e4ce009a626b371d4dcf8c39c8c1fdbdf96a5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/if/ifm-web/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/if/ifm-web/package.nix b/pkgs/by-name/if/ifm-web/package.nix
index b9d84eb75dff..c62c837e4dee 100644
--- a/pkgs/by-name/if/ifm-web/package.nix
+++ b/pkgs/by-name/if/ifm-web/package.nix
@@ -7,10 +7,10 @@
   nixosTests,
 }:
 let
-  version = "4.1.2";
+  version = "4.2.1";
   src = fetchurl {
     url = "https://github.com/misterunknown/ifm/releases/download/v${version}/cdn.ifm.php";
-    hash = "sha256-6oLCArDCHfsXbLfij6+9/NGACFqxfUBGRvOdCW1x6Fo=";
+    hash = "sha256-ELJJT30gmrto7BhfbtuYXye23j1V92dVE0D7Oj/Yask=";
   };
 
   serve_script = writeShellScript "ifm-serve" ''
