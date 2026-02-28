From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl: remove cygwin from platforms
Date: Sat, 28 Feb 2026 23:26:41 +0000
Message-ID: <495348.patch.779211d803e8@nixpkgs.nixlore.dev>
In-Reply-To: <495348@nixpkgs.nixlore.dev>
References: <495348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495348/commits/779211d803e80a8b03d780e018b250e7b005367a
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 9f2e781124e5..94e079d14019 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -125,6 +125,7 @@ let
       homepage = "https://www.tcl.tk/";
       license = lib.licenses.tcltk;
       platforms = lib.platforms.all;
+      badPlatforms = lib.platforms.cygwin;
       maintainers = with lib.maintainers; [ agbrooks ];
     };
 
