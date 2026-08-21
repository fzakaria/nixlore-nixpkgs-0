From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amd-libflame: 5.1 -> 5.3.2
Date: Fri, 21 Aug 2026 22:31:02 +0000
Message-ID: <555224.patch.b5e5284cafb3@nixpkgs.nixlore.dev>
In-Reply-To: <555224@nixpkgs.nixlore.dev>
References: <555224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555224/commits/b5e5284cafb323081ff4af8573b0d027719661c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amd-libflame/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amd-libflame/package.nix b/pkgs/by-name/am/amd-libflame/package.nix
index b72755f874b2..2ffa8f1aa26b 100644
--- a/pkgs/by-name/am/amd-libflame/package.nix
+++ b/pkgs/by-name/am/amd-libflame/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amd-libflame";
-  version = "5.1";
+  version = "5.3.2";
 
   src = fetchFromGitHub {
     owner = "amd";
     repo = "libflame";
     tag = finalAttrs.version;
-    hash = "sha256-9Z0e6RCJfqQlq3oT4fBu8rwPH1OWEKQ52rVDa0Y0rJU=";
+    hash = "sha256-Zl9qw8pb2z7+SKJujHg3/NVt0m2gdmFE6cVXS7wGzAI=";
   };
 
   postPatch = ''
