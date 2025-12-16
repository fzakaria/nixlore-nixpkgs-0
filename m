From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/50] python3Packages.pyobjc-framework-Security: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:20:16 +0000
Message-ID: <471221.patch.d8f820b26805@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/d8f820b2680517f62be441c7ac9833c73a831531
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyobjc-framework-Security/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyobjc-framework-Security/default.nix b/pkgs/development/python-modules/pyobjc-framework-Security/default.nix
index 8209ff78bd8d..f0952da074c9 100644
--- a/pkgs/development/python-modules/pyobjc-framework-Security/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-Security/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "ronaldoussoren";
     repo = "pyobjc";
     tag = "v${version}";
-    hash = "sha256-2qPGJ/1hXf3k8AqVLr02fVIM9ziVG9NMrm3hN1de1Us=";
+    hash = "sha256-vbw9F2CQRykP+042lTUL7hrJ2rVWnjk9JMKnUdPWTGQ=";
   };
 
   sourceRoot = "${src.name}/pyobjc-framework-Security";
