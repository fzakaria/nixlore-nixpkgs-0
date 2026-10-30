From: "Florian Bauer" <florian@fsrv.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lldpd: add fsrv-xyz to maintainers
Date: Fri, 30 Oct 2026 09:22:35 +0000
Message-ID: <580893.patch.89ee2fdcc8d0@nixpkgs.nixlore.dev>
In-Reply-To: <580893@nixpkgs.nixlore.dev>
References: <580893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580893/commits/89ee2fdcc8d0a97fe643dc8e2c4f3bbf89db7c3d
X-GitHub-Login: fsrv-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/lldpd/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ll/lldpd/package.nix b/pkgs/by-name/ll/lldpd/package.nix
index d3f4f92ee20c..20d267fcf552 100644
--- a/pkgs/by-name/ll/lldpd/package.nix
+++ b/pkgs/by-name/ll/lldpd/package.nix
@@ -65,7 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "802.1ab implementation (LLDP) to help you locate neighbors of all your equipment";
     homepage = "https://lldpd.github.io/";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ fpletz ];
+    maintainers = with lib.maintainers; [
+      fpletz
+      fsrv-xyz
+    ];
     platforms = lib.platforms.unix;
   };
 })
