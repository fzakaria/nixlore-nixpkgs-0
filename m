From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_mlc:_3.9a_=E2=86=92_3.12?=
Date: Wed, 03 Dec 2025 06:37:44 +0000
Message-ID: <467387.patch.1513877f74b8@nixpkgs.nixlore.dev>
In-Reply-To: <467387@nixpkgs.nixlore.dev>
References: <467387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467387/commits/1513877f74b889f50f8fc8f4ff92dcf1253e3601
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.intel.com/content/www/us/en/download/736633/intel-memory-latency-checker-intel-mlc.html
lists a SHA256 of: 4B8F7685D71998DD5D445432AB40C2115158462BFCD359113AE551A84E250C50

```bash
❯ nix hash convert --hash-algo sha256 4B8F7685D71998DD5D445432AB40C2115158462BFCD359113AE551A84E250C50
sha256-S492hdcZmN1dRFQyq0DCEVFYRiv801kROuVRqE4lDFA=
```
---
 pkgs/by-name/ml/mlc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ml/mlc/package.nix b/pkgs/by-name/ml/mlc/package.nix
index c6b8a3852dc2..b95dc687d22b 100644
--- a/pkgs/by-name/ml/mlc/package.nix
+++ b/pkgs/by-name/ml/mlc/package.nix
@@ -6,11 +6,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "mlc";
-  version = "3.9a";
+  version = "3.12";
 
   src = fetchurl {
-    url = "https://downloadmirror.intel.com/736634/mlc_v${version}.tgz";
-    sha256 = "EDa5V56qCPQxgCu4eddYiWDrk7vkYS0jisnG004L+jQ=";
+    url = "https://downloadmirror.intel.com/866182/mlc_v${version}.tgz";
+    hash = "sha256-S492hdcZmN1dRFQyq0DCEVFYRiv801kROuVRqE4lDFA=";
   };
 
   sourceRoot = "Linux";
