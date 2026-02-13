From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solanum: 0-unstable-2026-02-03 -> 0-unstable-2026-02-12
Date: Fri, 13 Feb 2026 07:39:49 +0000
Message-ID: <490036.patch.1b0da9debf25@nixpkgs.nixlore.dev>
In-Reply-To: <490036@nixpkgs.nixlore.dev>
References: <490036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490036/commits/1b0da9debf2568d1fa371de6f974620016925937
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solanum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solanum/package.nix b/pkgs/by-name/so/solanum/package.nix
index d251b455cec3..1b20e63e7ee0 100644
--- a/pkgs/by-name/so/solanum/package.nix
+++ b/pkgs/by-name/so/solanum/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation {
   pname = "solanum";
-  version = "0-unstable-2026-02-03";
+  version = "0-unstable-2026-02-12";
 
   src = fetchFromGitHub {
     owner = "solanum-ircd";
     repo = "solanum";
-    rev = "9778247c3dca59370b21c4f34f328c52e8b8c669";
-    hash = "sha256-qeAO4AcrPPUW+5TA20GcLSzTKGC51IrK53K9qtBxnH4=";
+    rev = "59e35e3f5e0943729f2b55f860416b63c4a0e73f";
+    hash = "sha256-sK0cbVP8IcPhSfBgO70Y7gXYaar6Ua7OZM1HzU0rk9Y=";
   };
 
   patches = [
