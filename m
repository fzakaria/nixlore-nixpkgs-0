From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-identity: 1.1.1 -> 1.2.0
Date: Wed, 07 Oct 2026 19:37:49 +0000
Message-ID: <571469.patch.46cf7f368e31@nixpkgs.nixlore.dev>
In-Reply-To: <571469@nixpkgs.nixlore.dev>
References: <571469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571469/commits/46cf7f368e31dd701e22e72575ea6a3b522e4302
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-identity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-identity/package.nix b/pkgs/by-name/gi/git-identity/package.nix
index 4d159ee4d920..381fb278352f 100644
--- a/pkgs/by-name/gi/git-identity/package.nix
+++ b/pkgs/by-name/gi/git-identity/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "git-identity";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "madx";
     repo = "git-identity";
     tag = "v${version}";
-    hash = "sha256-u4lIW0bntaKrVUwodXZ8ZwWxSZtLuhVSUAbIj8jjcLw=";
+    hash = "sha256-Wz3+rRi6k7cNXPPBE8L39UOABxaL+E8nNSAeKNMOQMM=";
   };
 
   nativeBuildInputs = [
