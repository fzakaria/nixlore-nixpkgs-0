From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pcapy-ng: 1.0.9 -> 2.1.0
Date: Thu, 20 Aug 2026 12:14:41 +0000
Message-ID: <554679.patch.20d5d180f469@nixpkgs.nixlore.dev>
In-Reply-To: <554679@nixpkgs.nixlore.dev>
References: <554679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554679/commits/20d5d180f4693b60faba36c0c9b7ed795e482a57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pcapy-ng/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pcapy-ng/default.nix b/pkgs/development/python-modules/pcapy-ng/default.nix
index 27c97d004948..1cd0fdd6ee07 100644
--- a/pkgs/development/python-modules/pcapy-ng/default.nix
+++ b/pkgs/development/python-modules/pcapy-ng/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pcapy-ng";
-  version = "1.0.9";
+  version = "2.1.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "stamparm";
     repo = "pcapy-ng";
     rev = version;
-    hash = "sha256-6LA2n7Kv0MiZcqUJpi0lDN4Q+GcOttYw7hJwVqK/DU0=";
+    hash = "sha256-7Bm+cEK2cAvsRO1v9m3iwdt0kx0bz0YKSpCd4p3JsYk=";
   };
 
   nativeBuildInputs = [
