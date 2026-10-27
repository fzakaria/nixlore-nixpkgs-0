From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-10-24 -> 2026-10-27
Date: Tue, 27 Oct 2026 19:39:24 +0000
Message-ID: <579770.patch.3d724d7fa9f4@nixpkgs.nixlore.dev>
In-Reply-To: <579770@nixpkgs.nixlore.dev>
References: <579770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579770/commits/3d724d7fa9f4d1d0fd94b4babcbcccf17632d052
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-10-24...2026-10-27
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index d21ffc0a7659..075bc8b54e7e 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-10-24";
+  version = "2026-10-27";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-tN+WV5FbTOmbGC36muiIakRoTGqWA/DFMbNM8uHCGXA=";
+    hash = "sha256-zAQhz2OUfExRzmj0Q7iwGmKACF/VkVuN89+cGaEW6B8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
