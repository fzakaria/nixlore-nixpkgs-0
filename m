From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noto-fonts: 2025.07.01 -> 2025.08.01
Date: Fri, 01 Aug 2025 17:27:05 +0000
Message-ID: <430174.patch.357c7e5f2e48@nixpkgs.nixlore.dev>
In-Reply-To: <430174@nixpkgs.nixlore.dev>
References: <430174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430174/commits/357c7e5f2e48f9d47060afca96f7a819845599d3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noto-fonts/package.nix b/pkgs/by-name/no/noto-fonts/package.nix
index 8e2e6151c4ca..2cc64ffee9a9 100644
--- a/pkgs/by-name/no/noto-fonts/package.nix
+++ b/pkgs/by-name/no/noto-fonts/package.nix
@@ -20,13 +20,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "noto-fonts${suffix}";
-  version = "2025.07.01";
+  version = "2025.08.01";
 
   src = fetchFromGitHub {
     owner = "notofonts";
     repo = "notofonts.github.io";
     rev = "noto-monthly-release-${version}";
-    hash = "sha256-H2mUG2+7+lVCjoAVvsuFK5NNm5LpjyF9ySlF3vriR1w=";
+    hash = "sha256-0qPsgf40iNd7t14wZ9mcdlAKjz1sbv3zo8pdzmejxdo=";
   };
 
   outputs = [
