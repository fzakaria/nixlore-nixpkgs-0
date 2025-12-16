From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/50] python3Packages.ward: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:20:27 +0000
Message-ID: <471221.patch.c60f18629f03@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/c60f18629f0309c743a0f26599991977a428dc67
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ward/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ward/default.nix b/pkgs/development/python-modules/ward/default.nix
index 56c465fa3cb4..888d3dfbb49f 100644
--- a/pkgs/development/python-modules/ward/default.nix
+++ b/pkgs/development/python-modules/ward/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "darrenburns";
     repo = "ward";
     tag = "release%2F${version}";
-    hash = "sha256-4dEMEEPySezgw3dIcYMl56HrhyaYlql9JvtamOn7Y8g=";
+    hash = "sha256-Qc209wGrBk5rPWR6vS17w9aQyydU6U/8QBD85LbJWV0=";
   };
 
   build-system = [ poetry-core ];
