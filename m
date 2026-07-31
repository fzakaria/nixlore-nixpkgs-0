From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] gnunet: fix homepage URL redirect
Date: Fri, 31 Jul 2026 07:28:18 +0000
Message-ID: <547659.patch.d8f876090b9e@nixpkgs.nixlore.dev>
In-Reply-To: <547659@nixpkgs.nixlore.dev>
References: <547659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547659/commits/d8f876090b9e331b43260d9d63ca8ba7f5468d76
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
