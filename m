From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash_unit: 2.3.2 -> 2.3.3
Date: Thu, 28 Aug 2025 18:57:05 +0000
Message-ID: <437991.patch.8eb0cdc5e760@nixpkgs.nixlore.dev>
In-Reply-To: <437991@nixpkgs.nixlore.dev>
References: <437991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437991/commits/8eb0cdc5e760272236c4e6e2c165f64b6e321b37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bash_unit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bash_unit/package.nix b/pkgs/by-name/ba/bash_unit/package.nix
index f50f0bc9bfa1..5a1e0c3638ac 100644
--- a/pkgs/by-name/ba/bash_unit/package.nix
+++ b/pkgs/by-name/ba/bash_unit/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bash_unit";
-  version = "2.3.2";
+  version = "2.3.3";
 
   src = fetchFromGitHub {
-    owner = "pgrange";
+    owner = "bash-unit";
     repo = "bash_unit";
     rev = "v${version}";
-    sha256 = "sha256-n5ehN7NrWID72xP7EYOk/mpnQJaDn71esIugWrLbZr0=";
+    hash = "sha256-uRUqa6sXaXXDes9JjyTsMlA+nYdTGdioM0/y2XDIiEw=";
   };
 
   patchPhase = ''
