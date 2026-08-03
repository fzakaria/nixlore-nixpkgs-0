From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-recent: 2.1.0 -> 2.2.0
Date: Mon, 03 Aug 2026 05:44:34 +0000
Message-ID: <548686.patch.d3769c05a512@nixpkgs.nixlore.dev>
In-Reply-To: <548686@nixpkgs.nixlore.dev>
References: <548686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548686/commits/d3769c05a512fc727972e7fcb85680211f127890
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-recent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-recent/package.nix b/pkgs/by-name/gi/git-recent/package.nix
index 00c1575ad9d1..7b44a7afa5a6 100644
--- a/pkgs/by-name/gi/git-recent/package.nix
+++ b/pkgs/by-name/gi/git-recent/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "git-recent";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "paulirish";
     repo = "git-recent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qE6UNNuFfB2n3MuR+9gCRQCJKe0jOgW8ZwzlBZwvkrs=";
+    hash = "sha256-ScgzMG40uR9+4cjTIHwmefSoAxVNELNx8fDVXGFl8rU=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
