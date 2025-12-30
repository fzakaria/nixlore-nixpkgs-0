From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] gf: 0-unstable-2025-11-09 -> 0-unstable-2025-12-25
Date: Tue, 30 Dec 2025 00:32:29 +0000
Message-ID: <475186.patch.eddd62c3c91f@nixpkgs.nixlore.dev>
In-Reply-To: <475186@nixpkgs.nixlore.dev>
References: <475186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475186/commits/eddd62c3c91f7e8889178f2311301b548daa6750
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gf/gf/package.nix b/pkgs/by-name/gf/gf/package.nix
index c342c5c9498a..78f7413b4148 100644
--- a/pkgs/by-name/gf/gf/package.nix
+++ b/pkgs/by-name/gf/gf/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "gf";
-  version = "0-unstable-2025-11-09";
+  version = "0-unstable-2025-12-25";
 
   src = fetchFromGitHub {
     repo = "gf";
     owner = "nakst";
-    rev = "64e7ece68a61d90db0dcc11a6d6eecab04af8561";
-    hash = "sha256-BvPgBJ/2pEoe4hIgqYi5JXI0ihOJkc/pXAJK/Kf9lVg=";
+    rev = "a8c0fb67756c043d63832c008e3ad12132b121cb";
+    hash = "sha256-OJE51lVkHWAgo7u/SX46s3pzQBeMW3zViiXJnB86bpo=";
   };
 
   nativeBuildInputs = [
