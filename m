From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/59] python3Packages.torch-tensorrt: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:23:03 +0000
Message-ID: <584769.patch.aa6b2542b4f8@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/aa6b2542b4f8678784a2eb4890f26bf59fd10718
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch-tensorrt/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch-tensorrt/default.nix b/pkgs/development/python-modules/torch-tensorrt/default.nix
index 32c894f52092..3678f942399d 100644
--- a/pkgs/development/python-modules/torch-tensorrt/default.nix
+++ b/pkgs/development/python-modules/torch-tensorrt/default.nix
@@ -51,7 +51,6 @@ buildPythonPackage (finalAttrs: {
     ;
 
   format = "wheel";
-  __structuredAttrs = true;
 
   dontUseWheelUnpack = true;
 
