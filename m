From: "Maksym Balatsko" <mbalatsko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/46] python3Packages.iisignature: remove mbalatsko from maintainers
Date: Sat, 03 Jan 2026 17:46:37 +0000
Message-ID: <476658.patch.30117c242b96@nixpkgs.nixlore.dev>
In-Reply-To: <476658@nixpkgs.nixlore.dev>
References: <476658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476658/commits/30117c242b96dcc6413d4748a385d3e4fe5a16b0
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iisignature/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/iisignature/default.nix b/pkgs/development/python-modules/iisignature/default.nix
index 7d11d4cbd226..607836d73978 100644
--- a/pkgs/development/python-modules/iisignature/default.nix
+++ b/pkgs/development/python-modules/iisignature/default.nix
@@ -33,6 +33,6 @@ buildPythonPackage rec {
     description = "Iterated integral signature calculations";
     homepage = "https://pypi.org/project/iisignature";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mbalatsko ];
+    maintainers = [ ];
   };
 }
