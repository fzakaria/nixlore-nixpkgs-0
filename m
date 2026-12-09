From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc-health-probe: 0.4.63 -> 0.4.64
Date: Wed, 09 Dec 2026 21:01:55 +0000
Message-ID: <600019.patch.4204a761b3b2@nixpkgs.nixlore.dev>
In-Reply-To: <600019@nixpkgs.nixlore.dev>
References: <600019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600019/commits/4204a761b3b2993edae6c5d396ba16b48f87c638
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc-health-probe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grpc-health-probe/package.nix b/pkgs/by-name/gr/grpc-health-probe/package.nix
index 135f289716a5..3f401447555b 100644
--- a/pkgs/by-name/gr/grpc-health-probe/package.nix
+++ b/pkgs/by-name/gr/grpc-health-probe/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "grpc-health-probe";
-  version = "0.4.63";
+  version = "0.4.64";
 
   src = fetchFromGitHub {
     owner = "grpc-ecosystem";
     repo = "grpc-health-probe";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-FEcNSgSqNCe0icHP3CMbSZs97h8QP8rCXD9YY08VHjk=";
+    hash = "sha256-Hm85KycNQNz5SClTJGn9Enq0DJD+6xaMPgcGNRC0fgc=";
   };
 
   tags = [
