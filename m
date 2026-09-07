From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nwjs: add eljamm as maintainer
Date: Mon, 07 Sep 2026 11:29:38 +0000
Message-ID: <560847.patch.92072795574f@nixpkgs.nixlore.dev>
In-Reply-To: <560847@nixpkgs.nixlore.dev>
References: <560847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560847/commits/92072795574f655f34255dbb6cb89c49aeed10d9
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwjs/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nw/nwjs/package.nix b/pkgs/by-name/nw/nwjs/package.nix
index 7a64f5ce3c54..6a194eb08635 100644
--- a/pkgs/by-name/nw/nwjs/package.nix
+++ b/pkgs/by-name/nw/nwjs/package.nix
@@ -178,7 +178,10 @@ stdenv.mkDerivation {
     ];
     changelog = "https://github.com/nwjs/nw.js/blob/nw-v${version}/CHANGELOG.md";
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    maintainers = [ lib.maintainers.mikaelfangel ];
+    maintainers = with lib.maintainers; [
+      mikaelfangel
+      eljamm
+    ];
     mainProgram = "nw";
     license = lib.licenses.mit;
   };
