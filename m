From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.memory-allocator: 0.2.0 -> 0.2.1
Date: Tue, 27 Oct 2026 22:05:31 +0000
Message-ID: <579814.patch.811d1997fe6b@nixpkgs.nixlore.dev>
In-Reply-To: <579814@nixpkgs.nixlore.dev>
References: <579814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579814/commits/811d1997fe6bae792241952b22717d99e90b5866
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/memory-allocator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/memory-allocator/default.nix b/pkgs/development/python-modules/memory-allocator/default.nix
index 4b0f1628de62..f89590afb4bf 100644
--- a/pkgs/development/python-modules/memory-allocator/default.nix
+++ b/pkgs/development/python-modules/memory-allocator/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "memory-allocator";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "memory_allocator";
-    hash = "sha256-Z108kQGduYyXRB3nPVxkiCHlroE/P1TNCYY9R0tI/iY=";
+    hash = "sha256-jBoEMsJom1K/P1y4nz2do8+l/fTNUNGMEjh0CGGtuLw=";
   };
 
   nativeBuildInputs = [ pkg-config ];
