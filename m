From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.podcats: adopt
Date: Fri, 20 Mar 2026 18:15:47 +0000
Message-ID: <501694.patch.a57bd1188150@nixpkgs.nixlore.dev>
In-Reply-To: <501694@nixpkgs.nixlore.dev>
References: <501694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501694/commits/a57bd118815002792c2c9cd54ac811b17af6c0c5
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/podcats/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/podcats/default.nix b/pkgs/development/python-modules/podcats/default.nix
index 30a68cafde42..64e9c11c9859 100644
--- a/pkgs/development/python-modules/podcats/default.nix
+++ b/pkgs/development/python-modules/podcats/default.nix
@@ -33,5 +33,6 @@ buildPythonPackage rec {
     mainProgram = "podcats";
     homepage = "https://github.com/jakubroztocil/podcats";
     license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ drawbu ];
   };
 }
