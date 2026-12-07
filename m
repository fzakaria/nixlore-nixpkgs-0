From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] justbuild: add ilkecan to maintainers
Date: Mon, 07 Dec 2026 13:49:00 +0000
Message-ID: <598771.patch.6af41189854c@nixpkgs.nixlore.dev>
In-Reply-To: <598771@nixpkgs.nixlore.dev>
References: <598771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598771/commits/6af41189854c49940097c87525a2a5e7ab7ecf16
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/justbuild/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
index c16377f206e2..a00b60be8afe 100644
--- a/pkgs/by-name/ju/justbuild/package.nix
+++ b/pkgs/by-name/ju/justbuild/package.nix
@@ -208,6 +208,9 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/just-buildsystem/justbuild/releases/tag/v${version}";
     mainProgram = "just";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ clkamp ];
+    maintainers = with lib.maintainers; [
+      clkamp
+      ilkecan
+    ];
   };
 }
