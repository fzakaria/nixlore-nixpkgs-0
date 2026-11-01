From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pgpy-dtc: fix license
Date: Sun, 01 Nov 2026 14:23:28 +0000
Message-ID: <581779.patch.42003be93315@nixpkgs.nixlore.dev>
In-Reply-To: <581779@nixpkgs.nixlore.dev>
References: <581779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581779/commits/42003be933152d0a19ec87706e25dd2fec15f1d4
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/pgpy-dtc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pgpy-dtc/default.nix b/pkgs/development/python-modules/pgpy-dtc/default.nix
index a57290cd7f8d..3d9deb9701db 100644
--- a/pkgs/development/python-modules/pgpy-dtc/default.nix
+++ b/pkgs/development/python-modules/pgpy-dtc/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/DigitalTrustCenter/PGPy_dtc";
     changelog = "https://github.com/DigitalTrustCenter/PGPy_dtc/releases/tag/${src.tag}";
     description = "Pretty Good Privacy for Python";
-    license = lib.licenses.eupl12;
+    license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ networkexception ];
   };
 }
