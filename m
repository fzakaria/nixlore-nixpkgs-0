From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiosendspin: 10.2.1 -> 10.2.2
Date: Fri, 30 Oct 2026 15:59:54 +0000
Message-ID: <581033.patch.382c2fa3211d@nixpkgs.nixlore.dev>
In-Reply-To: <581033@nixpkgs.nixlore.dev>
References: <581033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581033/commits/382c2fa3211dd34c7d5763ffceeb1e60bc3293f8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Sendspin/aiosendspin/compare/10.2.1...10.2.2

Changelog: https://github.com/Sendspin/aiosendspin/releases/tag/10.2.2
---
 pkgs/development/python-modules/aiosendspin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
index 261d4e3d5f2a..4fb1b79cad33 100644
--- a/pkgs/development/python-modules/aiosendspin/default.nix
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosendspin";
-  version = "10.2.1";
+  version = "10.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sendspin";
     repo = "aiosendspin";
     tag = finalAttrs.version;
-    hash = "sha256-Bwnm4FevQkOGWr3CPLpHVO9r83MuBY7g3Ik7MBK5+ao=";
+    hash = "sha256-Y8DXmuoQHXA3dtnQVGjp0sQX3R4NYjQVU2JtpsorqRQ=";
   };
 
   postPatch = ''
