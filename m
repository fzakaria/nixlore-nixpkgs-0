From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] python3Packages.blockfrost-python: add aciceri as maintainer
Date: Thu, 31 Jul 2025 14:08:17 +0000
Message-ID: <429859.patch.7214379e478b@nixpkgs.nixlore.dev>
In-Reply-To: <429859@nixpkgs.nixlore.dev>
References: <429859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429859/commits/7214379e478b1ce24d8f2fee60be5e12d4c7b288
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blockfrost-python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/blockfrost-python/default.nix b/pkgs/development/python-modules/blockfrost-python/default.nix
index 55c3a2d77dd0..2e07ff795d01 100644
--- a/pkgs/development/python-modules/blockfrost-python/default.nix
+++ b/pkgs/development/python-modules/blockfrost-python/default.nix
@@ -42,6 +42,6 @@ buildPythonPackage rec {
     description = "Python SDK for the Blockfrost.io API";
     homepage = "https://github.com/blockfrost/blockfrost-python";
     license = licenses.asl20;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ aciceri ];
   };
 }
