From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] cm256cc: add aciceri to maintainers
Date: Wed, 08 Oct 2025 11:05:17 +0000
Message-ID: <449871.patch.ed844b24e41c@nixpkgs.nixlore.dev>
In-Reply-To: <449871@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871/commits/ed844b24e41c6ed4af84c25107c73316df1d7b63
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cm256cc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cm/cm256cc/package.nix b/pkgs/by-name/cm/cm256cc/package.nix
index 476d6245f1d6..1484cff696f6 100644
--- a/pkgs/by-name/cm/cm256cc/package.nix
+++ b/pkgs/by-name/cm/cm256cc/package.nix
@@ -30,7 +30,10 @@ stdenv.mkDerivation rec {
     description = "Fast GF(256) Cauchy MDS Block Erasure Codec in C++";
     homepage = "https://github.com/f4exb/cm256cc";
     platforms = platforms.unix;
-    maintainers = with maintainers; [ alkeryn ];
+    maintainers = with maintainers; [
+      aciceri
+      alkeryn
+    ];
     license = licenses.gpl3;
   };
 }
