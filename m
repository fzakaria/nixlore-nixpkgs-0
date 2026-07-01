From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.py-opendisplay: relax epaper-dithering dependency
Date: Wed, 01 Jul 2026 04:16:22 +0000
Message-ID: <537281.patch.2b2f322e9873@nixpkgs.nixlore.dev>
In-Reply-To: <537281@nixpkgs.nixlore.dev>
References: <537281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537281/commits/2b2f322e9873a5223ec23c9581606937afa09a61
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-opendisplay/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/py-opendisplay/default.nix b/pkgs/development/python-modules/py-opendisplay/default.nix
index ae19b5d4cf9e..3aa00a1a279d 100644
--- a/pkgs/development/python-modules/py-opendisplay/default.nix
+++ b/pkgs/development/python-modules/py-opendisplay/default.nix
@@ -36,6 +36,8 @@ buildPythonPackage (finalAttrs: {
     pillow
   ];
 
+  pythonRelaxDeps = [ "epaper-dithering" ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
