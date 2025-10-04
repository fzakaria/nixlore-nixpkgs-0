From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] boehmgc: switch license to boehmGC
Date: Sat, 04 Oct 2025 14:58:01 +0000
Message-ID: <448555.patch.ce8345a25748@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/ce8345a25748c59029fae8d3e7a8c31ceb694626
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boehmgc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/boehmgc/package.nix b/pkgs/by-name/bo/boehmgc/package.nix
index 5755e462fad4..25531f535700 100644
--- a/pkgs/by-name/bo/boehmgc/package.nix
+++ b/pkgs/by-name/bo/boehmgc/package.nix
@@ -115,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
       C or C++ programs, though that is not its primary goal.
     '';
     changelog = "https://github.com/bdwgc/bdwgc/blob/v${finalAttrs.version}/ChangeLog";
-    license = "https://hboehm.info/gc/license.txt"; # non-copyleft, X11-style license
+    license = lib.licenses.boehmGC;
     maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.all;
   };
