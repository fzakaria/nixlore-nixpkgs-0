From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-protocols: 0-unstable-2025-09-26 -> 0-unstable-2026-01-08
Date: Tue, 13 Jan 2026 06:31:18 +0000
Message-ID: <479586.patch.bf2f0b739636@nixpkgs.nixlore.dev>
In-Reply-To: <479586@nixpkgs.nixlore.dev>
References: <479586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479586/commits/bf2f0b7396364d689bcb4b5767cf73aac54ed64e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-protocols/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-protocols/package.nix b/pkgs/by-name/co/cosmic-protocols/package.nix
index 44fc0a3fad81..17c26fa96fae 100644
--- a/pkgs/by-name/co/cosmic-protocols/package.nix
+++ b/pkgs/by-name/co/cosmic-protocols/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "cosmic-protocols";
-  version = "0-unstable-2025-09-26";
+  version = "0-unstable-2026-01-08";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-protocols";
-    rev = "d0e95be25e423cfe523b11111a3666ed7aaf0dc4";
-    hash = "sha256-KvXQJ/EIRyrlmi80WKl2T9Bn+j7GCfQlcjgcEVUxPkc=";
+    rev = "160b086abe03cd34a8a375d7fbe47b24308d1f38";
+    hash = "sha256-ymn+BUTTzyHquPn4hvuoA3y1owFj8LVrmsPu2cdkFQ8=";
   };
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
