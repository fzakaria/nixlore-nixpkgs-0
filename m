From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc-client-cli: 1.24.6 -> 1.24.7
Date: Mon, 27 Jul 2026 07:53:03 +0000
Message-ID: <546207.patch.3c00d4c2b81f@nixpkgs.nixlore.dev>
In-Reply-To: <546207@nixpkgs.nixlore.dev>
References: <546207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546207/commits/3c00d4c2b81fbbc83cd68334bb6728a84b85dc5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc-client-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grpc-client-cli/package.nix b/pkgs/by-name/gr/grpc-client-cli/package.nix
index 71a31fea8340..54e877cddc79 100644
--- a/pkgs/by-name/gr/grpc-client-cli/package.nix
+++ b/pkgs/by-name/gr/grpc-client-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "grpc-client-cli";
-  version = "1.24.6";
+  version = "1.24.7";
 
   src = fetchFromGitHub {
     owner = "vadimi";
     repo = "grpc-client-cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-5T5Ks98nOQmK3wexnSEZ5q1J9JNGorXpkLGWG5ie6Y4=";
+    sha256 = "sha256-F7huQ5iVdhwfMvG5GEyg3s2S1I9SiFuBznJpYnxoMsY=";
   };
 
-  vendorHash = "sha256-lwat8cp+Tr2KeUc5S2yNZtd3Jadxug0eQKLSsDZlT54=";
+  vendorHash = "sha256-LjLV3WcmbUU3x1JPC4qennwH3ZQxD96CyhjeFo6H2XY=";
 
   meta = {
     description = "Generic gRPC command line client";
