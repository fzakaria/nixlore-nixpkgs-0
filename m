From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tic-80: 1.2.0 -> 1.3.1
Date: Fri, 09 Oct 2026 11:04:00 +0000
Message-ID: <572092.patch.0f58d38fcda6@nixpkgs.nixlore.dev>
In-Reply-To: <572092@nixpkgs.nixlore.dev>
References: <572092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572092/commits/0f58d38fcda6bfc4f2c1682931b7049df3f57917
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tic-80/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
index 0a90d7f497f5..82d7d769c6ac 100644
--- a/pkgs/by-name/ti/tic-80/package.nix
+++ b/pkgs/by-name/ti/tic-80/package.nix
@@ -27,18 +27,18 @@ in
 
 stdenv.mkDerivation {
   pname = "tic-80";
-  version = "1.2.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "nesbox";
     repo = "TIC-80";
-    rev = "v1.2.0";
+    rev = "v1.3.1";
     # TIC-80 vendors its dependencies as submodules. For the following dependencies,
     # there are no (or no compatible) packages in nixpkgs yet, so we use the vendored
     # ones as a fill-in: wasm, squirrel, pocketpy, argparse, naett,
     # sdlgpu, mruby.
     fetchSubmodules = true;
-    hash = "sha256-RTtqgGAAolK1qoaKV08i/KfGu7fd34W+AyXeNcqPVgk=";
+    hash = "sha256-W3xtBtxaUzGDnIwKH8F0vs2SlUoqj6AzezGz7+R3v/4=";
   };
 
   # To avoid the awkward copyright range of "2017-1980", which would be caused by the
