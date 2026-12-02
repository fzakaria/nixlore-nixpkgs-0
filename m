From: "fractuscontext" <106440141+fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/fe/fex-dlls/package.nix
Date: Wed, 02 Dec 2026 08:35:38 +0000
Message-ID: <596488.patch.6ed31a3b6c8e@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488/commits/6ed31a3b6c8eddd0cf25e1835fac9b3cf2f77fc1
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Randy Eckenrode <randy@largeandhighquality.com>
---
 pkgs/by-name/fe/fex-dlls/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/fex-dlls/package.nix b/pkgs/by-name/fe/fex-dlls/package.nix
index fd7f90efbc7c..76a3772443c6 100644
--- a/pkgs/by-name/fe/fex-dlls/package.nix
+++ b/pkgs/by-name/fe/fex-dlls/package.nix
@@ -49,7 +49,10 @@ if !stdenv.hostPlatform.isWindows then
     };
 
     meta = meta // {
-      platforms = [ "aarch64-darwin" ];
+      platforms = [
+        "aarch64-darwin"
+        "aarch64-linux"
+      ];
     };
   }
 else
