From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.asyncer: remove defelo from maintainers
Date: Tue, 10 Nov 2026 19:11:10 +0000
Message-ID: <586333.patch.7c97de821f0d@nixpkgs.nixlore.dev>
In-Reply-To: <586333@nixpkgs.nixlore.dev>
References: <586333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586333/commits/7c97de821f0dc88b3e304d3fd89f11cc6d2453f1
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asyncer/default.nix b/pkgs/development/python-modules/asyncer/default.nix
index e8c32a2c8952..f13bb7ecda2f 100644
--- a/pkgs/development/python-modules/asyncer/default.nix
+++ b/pkgs/development/python-modules/asyncer/default.nix
@@ -38,6 +38,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/fastapi/asyncer";
     changelog = "https://github.com/fastapi/asyncer/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ defelo ];
+    maintainers = [ ];
   };
 }
