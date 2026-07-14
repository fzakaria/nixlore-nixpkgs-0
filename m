From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python3Packages.freenub: relax cbor2 constraint
Date: Tue, 14 Jul 2026 15:39:08 +0000
Message-ID: <541843.patch.6305d59f7c34@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/6305d59f7c3451f32e477e41116b4df752f95670
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/freenub/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/freenub/default.nix b/pkgs/development/python-modules/freenub/default.nix
index f138d0a7fade..ee075de2559b 100644
--- a/pkgs/development/python-modules/freenub/default.nix
+++ b/pkgs/development/python-modules/freenub/default.nix
@@ -35,6 +35,8 @@ buildPythonPackage rec {
     requests
   ];
 
+  pythonRelaxDeps = [ "cbor2" ];
+
   nativeCheckInputs = [
     busypie
     pytest-asyncio
