From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] airspyhf: add aciceri to maintainers
Date: Wed, 08 Oct 2025 11:05:13 +0000
Message-ID: <449871.patch.947fe263f2f9@nixpkgs.nixlore.dev>
In-Reply-To: <449871@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871/commits/947fe263f2f9b4c966dd58bb6d36058ec6c95c23
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airspyhf/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ai/airspyhf/package.nix b/pkgs/by-name/ai/airspyhf/package.nix
index 4d7759e1e0af..344c5da3be54 100644
--- a/pkgs/by-name/ai/airspyhf/package.nix
+++ b/pkgs/by-name/ai/airspyhf/package.nix
@@ -29,7 +29,10 @@ stdenv.mkDerivation {
     description = "User mode driver for Airspy HF+";
     homepage = "https://github.com/airspy/airspyhf";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ sikmir ];
+    maintainers = with maintainers; [
+      aciceri
+      sikmir
+    ];
     platforms = platforms.unix;
   };
 }
