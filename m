From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetraproc: 0.9.2 -> 0.10.0
Date: Thu, 20 Nov 2025 01:06:45 +0000
Message-ID: <463342.patch.68646123fc90@nixpkgs.nixlore.dev>
In-Reply-To: <463342@nixpkgs.nixlore.dev>
References: <463342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463342/commits/68646123fc90dbb892a4a0df11622726e7c0ba3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetraproc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tetraproc/package.nix b/pkgs/by-name/te/tetraproc/package.nix
index 915954bea577..3aa5b042a571 100644
--- a/pkgs/by-name/te/tetraproc/package.nix
+++ b/pkgs/by-name/te/tetraproc/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation rec {
   pname = "tetraproc";
-  version = "0.9.2";
+  version = "0.10.0";
 
   src = fetchurl {
     url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-kRak33RuYusG6U5FOf9b9vOJUjNK3zqoLL0V/bWBJqs=";
+    sha256 = "sha256-rDnFyjWaFdHcEdREdIEUGK95xg1Ghpj7rADgGq5VOXw=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
