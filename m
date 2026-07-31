From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.daft: add GaetanLepage to maintainers
Date: Fri, 31 Jul 2026 23:42:01 +0000
Message-ID: <547932.patch.ea456eb18566@nixpkgs.nixlore.dev>
In-Reply-To: <547932@nixpkgs.nixlore.dev>
References: <547932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547932/commits/ea456eb18566deac03dcb5f75361015319eec7d4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daft/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/daft/default.nix b/pkgs/development/python-modules/daft/default.nix
index 978534300c54..f099335f75c5 100644
--- a/pkgs/development/python-modules/daft/default.nix
+++ b/pkgs/development/python-modules/daft/default.nix
@@ -372,7 +372,10 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/Eventual-Inc/Daft";
     changelog = "https://github.com/Eventual-Inc/Daft/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ derdennisop ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      derdennisop
+    ];
     mainProgram = "daft";
     platforms = lib.platforms.unix;
   };
