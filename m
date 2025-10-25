From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-recent: 2.0.4 -> 2.1.0
Date: Sat, 25 Oct 2025 20:01:34 +0000
Message-ID: <455628.patch.30420a4ae679@nixpkgs.nixlore.dev>
In-Reply-To: <455628@nixpkgs.nixlore.dev>
References: <455628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455628/commits/30420a4ae67906e5d4e083a0881f9ea5cac38118
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-recent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-recent/package.nix b/pkgs/by-name/gi/git-recent/package.nix
index e1c895ce03cb..1f707626eada 100644
--- a/pkgs/by-name/gi/git-recent/package.nix
+++ b/pkgs/by-name/gi/git-recent/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "git-recent";
-  version = "2.0.4";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "paulirish";
     repo = "git-recent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b6AWLEXCOza+lIHlvyYs3M6yHGr2StYXzl7OsA9gv/k=";
+    hash = "sha256-qE6UNNuFfB2n3MuR+9gCRQCJKe0jOgW8ZwzlBZwvkrs=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
