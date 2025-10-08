From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] dab_lib: add aciceri to maintainers
Date: Wed, 08 Oct 2025 11:05:19 +0000
Message-ID: <449871.patch.007bc46c6af7@nixpkgs.nixlore.dev>
In-Reply-To: <449871@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871/commits/007bc46c6af7e625aed1d0129e941bc6ef726b4d
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dab_lib/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/dab_lib/package.nix b/pkgs/by-name/da/dab_lib/package.nix
index 2a0a5c2dc620..ae23999d78e4 100644
--- a/pkgs/by-name/da/dab_lib/package.nix
+++ b/pkgs/by-name/da/dab_lib/package.nix
@@ -38,7 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "DAB/DAB+ decoding library";
     homepage = "https://github.com/JvanKatwijk/dab-cmdline";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ alexwinter ];
+    maintainers = with maintainers; [
+      aciceri
+      alexwinter
+    ];
     platforms = platforms.unix;
   };
 })
