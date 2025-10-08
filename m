From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] aptdec: add aciceri to maintainers
Date: Wed, 08 Oct 2025 11:05:15 +0000
Message-ID: <449871.patch.4e5a0d169920@nixpkgs.nixlore.dev>
In-Reply-To: <449871@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871/commits/4e5a0d1699201c8e1ba7ca3b0a2e2f7d55c4872b
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aptdec/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/aptdec/package.nix b/pkgs/by-name/ap/aptdec/package.nix
index 608774716091..213c7762809d 100644
--- a/pkgs/by-name/ap/aptdec/package.nix
+++ b/pkgs/by-name/ap/aptdec/package.nix
@@ -37,7 +37,10 @@ stdenv.mkDerivation rec {
     mainProgram = "aptdec";
     homepage = "https://github.com/Xerbo/aptdec";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ alexwinter ];
+    maintainers = with maintainers; [
+      aciceri
+      alexwinter
+    ];
     platforms = platforms.unix;
   };
 }
