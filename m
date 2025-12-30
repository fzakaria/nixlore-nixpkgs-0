From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtkwave: 3.3.125 -> 3.3.126
Date: Tue, 30 Dec 2025 15:42:23 +0000
Message-ID: <475345.patch.bcb4910a5e69@nixpkgs.nixlore.dev>
In-Reply-To: <475345@nixpkgs.nixlore.dev>
References: <475345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475345/commits/bcb4910a5e699b912b4670409c5923c31c247668
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtkwave/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtkwave/package.nix b/pkgs/by-name/gt/gtkwave/package.nix
index d87503a827a2..025eb2b8745d 100644
--- a/pkgs/by-name/gt/gtkwave/package.nix
+++ b/pkgs/by-name/gt/gtkwave/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gtkwave";
-  version = "3.3.125";
+  version = "3.3.126";
 
   src = fetchurl {
     url = "mirror://sourceforge/gtkwave/${pname}-gtk3-${version}.tar.gz";
-    sha256 = "sha256-Musd9N/Vbg3eF+igjeYPIBOK8BeoqK1kUi9pYnVixDc=";
+    sha256 = "sha256-llAZ10gpdGtdHTgqnPHiciRskRAdDhMfDaUSyUulgWo=";
   };
 
   nativeBuildInputs = [
