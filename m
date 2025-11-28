From: "ManUtopiK" <emmanuel.salomon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fix: should pass treefmt
Date: Fri, 28 Nov 2025 22:25:50 +0000
Message-ID: <466081.patch.d7c35aad4b18@nixpkgs.nixlore.dev>
In-Reply-To: <466081@nixpkgs.nixlore.dev>
References: <466081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466081/commits/d7c35aad4b189de68c56929032287d5248a31322
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webcamize/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/webcamize/package.nix b/pkgs/by-name/we/webcamize/package.nix
index 7fafc12750dc..bb5ec4b4d65f 100644
--- a/pkgs/by-name/we/webcamize/package.nix
+++ b/pkgs/by-name/we/webcamize/package.nix
@@ -38,10 +38,10 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Use (almost) any camera as a webcam on Linux";
     longDescription = ''
-       Webcamize allows you to use basically any modern camera as a webcam on Linux—your DSLR,
-       mirrorless, camcorder, point-and-shoot, and even some smartphones/tablets. It also gets
-       many webcams that don't work out of the box on Linux up and running.
-     '';
+      Webcamize allows you to use basically any modern camera as a webcam on Linux—your DSLR,
+      mirrorless, camcorder, point-and-shoot, and even some smartphones/tablets. It also gets
+      many webcams that don't work out of the box on Linux up and running.
+    '';
     homepage = "https://github.com/cowtoolz/webcamize";
     changelog = "https://github.com/cowtoolz/webcamize/releases/tag/v${version}";
     license = lib.licenses.bsd2;
