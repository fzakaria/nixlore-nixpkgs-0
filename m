From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mstflint: 4.34.0-1 -> 4.34.1-2
Date: Mon, 22 Dec 2025 22:59:37 +0000
Message-ID: <473437.patch.afad25e56f5a@nixpkgs.nixlore.dev>
In-Reply-To: <473437@nixpkgs.nixlore.dev>
References: <473437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473437/commits/afad25e56f5a5bf71d55ba7cc50e6743d704b07c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mstflint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ms/mstflint/package.nix b/pkgs/by-name/ms/mstflint/package.nix
index 1683fb968e3a..57db8120ee50 100644
--- a/pkgs/by-name/ms/mstflint/package.nix
+++ b/pkgs/by-name/ms/mstflint/package.nix
@@ -28,11 +28,11 @@ stdenv.mkDerivation rec {
   pname = "mstflint";
 
   # if you update the version of this package, also update the input hash in mstflint_access!
-  version = "4.34.0-1";
+  version = "4.34.1-2";
 
   src = fetchurl {
     url = "https://github.com/Mellanox/mstflint/releases/download/v${version}/mstflint-${version}.tar.gz";
-    hash = "sha256-MOFfbrjwnWXVskFCF2pgjf1Z8nkZV0l+CLfGWzxmmIg=";
+    hash = "sha256-NQ5PAlMXszrpDEoNeIC82HBoi5bgqOLDMu311oS1gWU=";
   };
 
   nativeBuildInputs = [
