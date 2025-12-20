From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.fastrlock: remove hyphon81 from maintainers
Date: Sat, 20 Dec 2025 10:16:29 +0000
Message-ID: <472660.patch.88ef826c56b8@nixpkgs.nixlore.dev>
In-Reply-To: <472660@nixpkgs.nixlore.dev>
References: <472660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472660/commits/88ef826c56b8e0c864c35d107d4fb12e292bccbd
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastrlock/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fastrlock/default.nix b/pkgs/development/python-modules/fastrlock/default.nix
index f6a46cbf2918..c65ca6f27686 100644
--- a/pkgs/development/python-modules/fastrlock/default.nix
+++ b/pkgs/development/python-modules/fastrlock/default.nix
@@ -34,6 +34,6 @@ buildPythonPackage rec {
     description = "RLock implementation for CPython";
     homepage = "https://github.com/scoder/fastrlock";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hyphon81 ];
+    maintainers = [ ];
   };
 }
