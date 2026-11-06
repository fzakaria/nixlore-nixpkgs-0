From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshified: 1.2.8 -> 1.2.9
Date: Fri, 06 Nov 2026 19:23:35 +0000
Message-ID: <584134.patch.22913b2d05b6@nixpkgs.nixlore.dev>
In-Reply-To: <584134@nixpkgs.nixlore.dev>
References: <584134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584134/commits/22913b2d05b6dce899847800b229f6329dda7fdc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshified/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sshified/package.nix b/pkgs/by-name/ss/sshified/package.nix
index a0e9fbaad65f..f6eaec348734 100644
--- a/pkgs/by-name/ss/sshified/package.nix
+++ b/pkgs/by-name/ss/sshified/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "sshified";
-  version = "1.2.8";
+  version = "1.2.9";
 
   src = fetchFromGitHub {
     owner = "hoffie";
     repo = "sshified";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4xPeUdmwTzhNmBjmmhyZKp2p2RNdTNJRnJ19/A7xHPM=";
+    hash = "sha256-vwmBV4w+vNpMqCzumE4OHq02nsoQxZ1BAC2dWS5GC3Q=";
   };
 
   vendorHash = null;
