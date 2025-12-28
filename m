From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projectm-sdl-cpp: 0-unstable-2025-10-17 -> 0-unstable-2025-12-27
Date: Sun, 28 Dec 2025 23:48:53 +0000
Message-ID: <474913.patch.e245221d9e90@nixpkgs.nixlore.dev>
In-Reply-To: <474913@nixpkgs.nixlore.dev>
References: <474913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474913/commits/e245221d9e9060fbcb37ecd648a36bb3498788e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projectm-sdl-cpp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/projectm-sdl-cpp/package.nix b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
index f5b99b1af790..be208bacb07d 100644
--- a/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
+++ b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "projectm-sdl-cpp";
-  version = "0-unstable-2025-10-17";
+  version = "0-unstable-2025-12-27";
 
   src = fetchFromGitHub {
     owner = "projectM-visualizer";
     repo = "frontend-sdl-cpp";
-    rev = "72e5632897c9d9bef452c679d3cbe8c7b4bb4157";
-    hash = "sha256-uO2+CX2DqVn6NdcZhBlKFIPuUQpz6N8LazG3ALJTSx0=";
+    rev = "0231108c9574c7ba04490fe0036b314f7f37ca6e";
+    hash = "sha256-NSwy0pJeJpqRxQI451J2kdevNt5EWUF4REhsmF0HS3w=";
     fetchSubmodules = true;
   };
 
