From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc-health-probe: 0.4.62 -> 0.4.63
Date: Wed, 25 Nov 2026 10:40:37 +0000
Message-ID: <592976.patch.7638f06d41c1@nixpkgs.nixlore.dev>
In-Reply-To: <592976@nixpkgs.nixlore.dev>
References: <592976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592976/commits/7638f06d41c1537f77d20f4a848525754791df65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc-health-probe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grpc-health-probe/package.nix b/pkgs/by-name/gr/grpc-health-probe/package.nix
index a9c376d5d6b0..135f289716a5 100644
--- a/pkgs/by-name/gr/grpc-health-probe/package.nix
+++ b/pkgs/by-name/gr/grpc-health-probe/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "grpc-health-probe";
-  version = "0.4.62";
+  version = "0.4.63";
 
   src = fetchFromGitHub {
     owner = "grpc-ecosystem";
     repo = "grpc-health-probe";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Kd7NAW3OVOTBRsVyldCyGZ/1Pgul6Fq59FhrBL68R+U=";
+    hash = "sha256-FEcNSgSqNCe0icHP3CMbSZs97h8QP8rCXD9YY08VHjk=";
   };
 
   tags = [
