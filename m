From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projectm-sdl-cpp: 0-unstable-2025-05-20 -> 0-unstable-2025-10-08
Date: Thu, 09 Oct 2025 09:29:55 +0000
Message-ID: <450224.patch.74f99c7a8fb2@nixpkgs.nixlore.dev>
In-Reply-To: <450224@nixpkgs.nixlore.dev>
References: <450224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450224/commits/74f99c7a8fb2ef7452017f189d85922c383914b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projectm-sdl-cpp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/projectm-sdl-cpp/package.nix b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
index 374ae12bcfdd..d5b93b643ce7 100644
--- a/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
+++ b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "projectm-sdl-cpp";
-  version = "0-unstable-2025-05-20";
+  version = "0-unstable-2025-10-08";
 
   src = fetchFromGitHub {
     owner = "projectM-visualizer";
     repo = "frontend-sdl-cpp";
-    rev = "85dfdda3dcb139c7e1eb47fd5e4723114e4fb86b";
-    hash = "sha256-FHOncC6fhs1CPNMBGtA+QB+NHVn4QlF2Qn9NJb5j3p8=";
+    rev = "7131af0618e4d7f4b64c623ad92795fef5a2d87a";
+    hash = "sha256-pXQGMwjOh7LjDuUPbXp5l9O4aSWqnTxdZSMtDzZ8118=";
     fetchSubmodules = true;
   };
 
