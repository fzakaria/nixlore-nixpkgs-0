From: "Romain Paquet" <rpqt@rpqt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] djot-js: 0.3.1 -> 0.3.2
Date: Wed, 12 Nov 2025 21:07:35 +0000
Message-ID: <461044.patch.bbc724409004@nixpkgs.nixlore.dev>
In-Reply-To: <461044@nixpkgs.nixlore.dev>
References: <461044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461044/commits/bbc72440900417e3f7c41060acddb2c0f9fbe02e
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djot-js/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dj/djot-js/package.nix b/pkgs/by-name/dj/djot-js/package.nix
index a04ec1d68e40..c804c890bd75 100644
--- a/pkgs/by-name/dj/djot-js/package.nix
+++ b/pkgs/by-name/dj/djot-js/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage rec {
   pname = "djot-js";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "jgm";
     repo = "djot.js";
     rev = "@djot/djot@${version}";
-    hash = "sha256-dQfjI+8cKqn4qLT9eUKfCP++BFCWQ/MmrlQNVRNCFuU=";
+    hash = "sha256-SkE7ssWC62sYZNshB8ncfMVI4NEyEbzO5IVIDsKtynU=";
   };
 
   npmDepsHash = "sha256-FjrjwhVv2WRjbEga9w37lwz7KYgTTHGsoqt496Uq/0c=";
