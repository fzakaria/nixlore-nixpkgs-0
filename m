From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wineasio: add thunze to maintainers
Date: Sat, 14 Feb 2026 19:26:11 +0000
Message-ID: <490483.patch.781755e14f24@nixpkgs.nixlore.dev>
In-Reply-To: <490483@nixpkgs.nixlore.dev>
References: <490483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490483/commits/781755e14f24545bb401ae026f581eb4380ba929
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wineasio/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wineasio/package.nix b/pkgs/by-name/wi/wineasio/package.nix
index 717f6bff4e84..c5705daba044 100644
--- a/pkgs/by-name/wi/wineasio/package.nix
+++ b/pkgs/by-name/wi/wineasio/package.nix
@@ -89,7 +89,10 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2
       lgpl21
     ];
-    maintainers = with lib.maintainers; [ lovesegfault ];
+    maintainers = with lib.maintainers; [
+      lovesegfault
+      thunze
+    ];
     platforms = [ "x86_64-linux" ];
   };
 })
