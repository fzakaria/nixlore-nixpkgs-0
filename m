From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] python3Packages.cardano-tools: add aciceri as maintainer
Date: Thu, 31 Jul 2025 14:08:18 +0000
Message-ID: <429859.patch.06faa43cff9b@nixpkgs.nixlore.dev>
In-Reply-To: <429859@nixpkgs.nixlore.dev>
References: <429859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429859/commits/06faa43cff9b9894b006303934a29ac9762706f6
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cardano-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cardano-tools/default.nix b/pkgs/development/python-modules/cardano-tools/default.nix
index 60246494fe99..bf3edc9157ff 100644
--- a/pkgs/development/python-modules/cardano-tools/default.nix
+++ b/pkgs/development/python-modules/cardano-tools/default.nix
@@ -32,6 +32,6 @@ buildPythonPackage rec {
     description = "Python module for interfacing with the Cardano blockchain";
     homepage = "https://gitlab.com/viperscience/cardano-tools";
     license = licenses.asl20;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ aciceri ];
   };
 }
