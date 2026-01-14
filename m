From: "Elias Chokeir" <112160364+ltpie123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/la/lazymake/package.nix
Date: Wed, 14 Jan 2026 00:48:45 +0000
Message-ID: <479887.patch.f856593ef6a0@nixpkgs.nixlore.dev>
In-Reply-To: <479887@nixpkgs.nixlore.dev>
References: <479887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479887/commits/f856593ef6a06872268815674768673300fa193d
X-GitHub-Login: ltpie123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/by-name/la/lazymake/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lazymake/package.nix b/pkgs/by-name/la/lazymake/package.nix
index 101c21edbdc3..2db7214044ed 100644
--- a/pkgs/by-name/la/lazymake/package.nix
+++ b/pkgs/by-name/la/lazymake/package.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "rshelekhov";
     repo = "lazymake";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-fEAU3ehb4ClsJiKknDcZMik0ux5zyYU+JoAfEpwNUe8=";
   };
 
