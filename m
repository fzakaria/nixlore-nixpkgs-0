From: "claymorwan" <claymorwan@fembois.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rtl88x2bu: unstable-2025-05-29 -> unstable-2025-12-4
Date: Mon, 08 Dec 2025 14:08:25 +0000
Message-ID: <468993.patch.17bf412d5559@nixpkgs.nixlore.dev>
In-Reply-To: <468993@nixpkgs.nixlore.dev>
References: <468993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468993/commits/17bf412d55594e7b5e1071a049decc4471534bc3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ae7eee0b98689d5239c9d98ad396c235f42e657b)
---
 pkgs/os-specific/linux/rtl88x2bu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
index c67004f0d239..edb419287a3c 100644
--- a/pkgs/os-specific/linux/rtl88x2bu/default.nix
+++ b/pkgs/os-specific/linux/rtl88x2bu/default.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "rtl88x2bu";
-  version = "${kernel.version}-unstable-2025-05-29";
+  version = "${kernel.version}-unstable-2025-12-4";
 
   src = fetchFromGitHub {
     owner = "RinCat";
