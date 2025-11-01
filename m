From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencl-caps-viewer: 1.20 -> 1.30
Date: Sat, 01 Nov 2025 01:47:18 +0000
Message-ID: <457413.patch.8ec4bfe0eca9@nixpkgs.nixlore.dev>
In-Reply-To: <457413@nixpkgs.nixlore.dev>
References: <457413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457413/commits/8ec4bfe0eca9eada8c502d2b1cf338f762660903
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencl-caps-viewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencl-caps-viewer/package.nix b/pkgs/by-name/op/opencl-caps-viewer/package.nix
index bff2baab4143..11fe0005439a 100644
--- a/pkgs/by-name/op/opencl-caps-viewer/package.nix
+++ b/pkgs/by-name/op/opencl-caps-viewer/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencl-caps-viewer";
-  version = "1.20";
+  version = "1.30";
 
   src = fetchFromGitHub {
     owner = "SaschaWillems";
     repo = "OpenCLCapsViewer";
     tag = finalAttrs.version;
-    hash = "sha256-P7G8FvVXzDAfN3d4pGXC+c9x4bY08/cJNYQ6lvjyVCQ=";
+    hash = "sha256-fQDBo1/mT6Re6FgdB8ImDRAIsnstnzQsz04cRGgjM/M=";
     fetchSubmodules = true;
   };
 
