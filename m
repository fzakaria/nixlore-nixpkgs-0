From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vegeta: 12.12.0 -> 12.13.0
Date: Fri, 31 Oct 2025 12:48:56 +0000
Message-ID: <457231.patch.7f041207c656@nixpkgs.nixlore.dev>
In-Reply-To: <457231@nixpkgs.nixlore.dev>
References: <457231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457231/commits/7f041207c6567e02cd4bef8a548c213230420b71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vegeta/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vegeta/package.nix b/pkgs/by-name/ve/vegeta/package.nix
index 950ddd96b297..303e0dd95251 100644
--- a/pkgs/by-name/ve/vegeta/package.nix
+++ b/pkgs/by-name/ve/vegeta/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule rec {
   pname = "vegeta";
-  version = "12.12.0";
+  version = "12.13.0";
   rev = "03ca49e9b419c106db29d687827c4c823d8b8ece";
 
   src = fetchFromGitHub {
     owner = "tsenart";
     repo = "vegeta";
     rev = "v${version}";
-    hash = "sha256-nTtQ/BB5rU+0k4dPRCmukCRNI0iFTjHIJiSTN0cNR+Q=";
+    hash = "sha256-Co+bGUSdiapDSJpcgOlCGMU3p0BfjtG1WjmErR8W/OM=";
   };
 
   vendorHash = "sha256-0Ho1HYckFHaWEE6Ti3fIL/t0hBj5MnKOd4fOZx+LYiE=";
