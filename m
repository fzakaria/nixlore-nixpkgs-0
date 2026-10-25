From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2026.1.0-unstable-2026-09-21 -> 2026.1.0-unstable-2026-10-24
Date: Sun, 25 Oct 2026 13:06:38 +0000
Message-ID: <578794.patch.494e0cdd2f87@nixpkgs.nixlore.dev>
In-Reply-To: <578794@nixpkgs.nixlore.dev>
References: <578794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578794/commits/494e0cdd2f8734d928bd3185ac8d2d7d3ca8d531
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 3778dd34e441..9cc8ffc0de6e 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-09-21";
+  version = "2026.1.0-unstable-2026-10-24";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "043bfc1be415962151217709a101422404ea36a6";
-    hash = "sha256-VS6Kt5EA+TNoQ/NzVFHMoBhOoopDZafZ3MqaJQyI3MU=";
+    rev = "655c812024a64b0ec32871e8640fbd9e783ea094";
+    hash = "sha256-QN61/IG9rXU2mhca5QZH5nKJW8vlhhRFGCrBOg1QW2Y=";
   };
 
   aruco = callPackage ./aruco.nix { };
