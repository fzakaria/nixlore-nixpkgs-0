From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] gnunet: fix homepage URL redirect
Date: Thu, 05 Nov 2026 14:01:58 +0000
Message-ID: <583622.patch.40f90778e6f0@nixpkgs.nixlore.dev>
In-Reply-To: <583622@nixpkgs.nixlore.dev>
References: <583622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583622/commits/40f90778e6f0d9f095f1dd286ecb90855a101c9b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8f876090b9e331b43260d9d63ca8ba7f5468d76)
---
 pkgs/by-name/gn/gnunet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnunet/package.nix b/pkgs/by-name/gn/gnunet/package.nix
index a72841ffdb1f..68efcc0bfeb5 100644
--- a/pkgs/by-name/gn/gnunet/package.nix
+++ b/pkgs/by-name/gn/gnunet/package.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
       network are rewarded with better service.
     '';
 
-    homepage = "https://gnunet.org/";
+    homepage = "https://www.gnunet.org/en/";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ pstn ];
     teams = with lib.teams; [ ngi ];
