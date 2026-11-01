From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alienarena: 7.72.3 -> 7.72.4
Date: Sun, 01 Nov 2026 15:31:45 +0000
Message-ID: <581806.patch.4d5c01255524@nixpkgs.nixlore.dev>
In-Reply-To: <581806@nixpkgs.nixlore.dev>
References: <581806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581806/commits/4d5c012555249f73c180a95a6ec2336c595870c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alienarena/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alienarena/package.nix b/pkgs/by-name/al/alienarena/package.nix
index 11c383309712..28719e72ccf9 100644
--- a/pkgs/by-name/al/alienarena/package.nix
+++ b/pkgs/by-name/al/alienarena/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "alienarena";
-  version = "7.72.3";
+  version = "7.72.4";
 
   src = fetchFromGitHub {
     owner = "alienarena";
     repo = "alienarena";
     rev = version;
-    hash = "sha256-BBPQNPpRF8NbgNH0Iha0gGPfu+qrS+yPXUBV895AsG0=";
+    hash = "sha256-DV17mSjFTHjdbFMAMs9OPaxxL3XoO7/yG9KdgLI3CAQ=";
   };
 
   nativeBuildInputs = [ pkg-config ];
