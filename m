From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.shazamio: rename dependency dataclass to adaptix
Date: Wed, 12 Aug 2026 10:06:55 +0000
Message-ID: <551811.patch.367240db9ad8@nixpkgs.nixlore.dev>
In-Reply-To: <551811@nixpkgs.nixlore.dev>
References: <551811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551811/commits/367240db9ad842081b7037167e599512cec6df72
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shazamio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shazamio/default.nix b/pkgs/development/python-modules/shazamio/default.nix
index 3c52b4c910c3..05d77d03ace2 100644
--- a/pkgs/development/python-modules/shazamio/default.nix
+++ b/pkgs/development/python-modules/shazamio/default.nix
@@ -6,7 +6,7 @@
   wheel,
   aiofiles,
   aiohttp,
-  dataclass-factory,
+  adaptix,
   numpy,
   pydantic,
   pydub,
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aiofiles
     aiohttp
-    dataclass-factory
+    adaptix
     numpy
     pydantic
     pydub
