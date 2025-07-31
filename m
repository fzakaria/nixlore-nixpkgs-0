From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] python3Packages.ogmios: add aciceri as maintainer
Date: Thu, 31 Jul 2025 14:08:19 +0000
Message-ID: <429859.patch.29c83be807f7@nixpkgs.nixlore.dev>
In-Reply-To: <429859@nixpkgs.nixlore.dev>
References: <429859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429859/commits/29c83be807f7cbd2b9b3b2c5043637c423b2abf1
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ogmios/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ogmios/default.nix b/pkgs/development/python-modules/ogmios/default.nix
index 0e92b8d077e1..2a90cbd2807e 100644
--- a/pkgs/development/python-modules/ogmios/default.nix
+++ b/pkgs/development/python-modules/ogmios/default.nix
@@ -44,6 +44,6 @@ buildPythonPackage rec {
     description = "Python client for Ogmios";
     homepage = "https://gitlab.com/viperscience/ogmios-python";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ aciceri ];
   };
 }
