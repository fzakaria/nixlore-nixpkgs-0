From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sensible-utils: 0.0.24 -> 0.0.26
Date: Wed, 27 Aug 2025 21:31:16 +0000
Message-ID: <437680.patch.cfd8de4d2d82@nixpkgs.nixlore.dev>
In-Reply-To: <437680@nixpkgs.nixlore.dev>
References: <437680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437680/commits/cfd8de4d2d82259e31a0bb638f7caa668b249461
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sensible-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sensible-utils/package.nix b/pkgs/by-name/se/sensible-utils/package.nix
index 249c11cf7ad5..7bdd988ad087 100644
--- a/pkgs/by-name/se/sensible-utils/package.nix
+++ b/pkgs/by-name/se/sensible-utils/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation rec {
   pname = "sensible-utils";
-  version = "0.0.24";
+  version = "0.0.26";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = "sensible-utils";
     rev = "debian/${version}";
-    sha256 = "sha256-omdg5df/TxURarrqawsB3+B85siDJxDaex/2rx5csXI=";
+    sha256 = "sha256-vxzCICkF3KDBe+IIZ63JMiZmfHOllHf1Xtw/vWaimc8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
