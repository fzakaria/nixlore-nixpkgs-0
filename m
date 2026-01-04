From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asmjit: 0-unstable-2025-12-13 -> 0-unstable-2026-01-03
Date: Sun, 04 Jan 2026 12:43:45 +0000
Message-ID: <476844.patch.a7038aee7354@nixpkgs.nixlore.dev>
In-Reply-To: <476844@nixpkgs.nixlore.dev>
References: <476844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476844/commits/a7038aee73540f87ad7781ce9c285908e71f810e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asmjit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asmjit/package.nix b/pkgs/by-name/as/asmjit/package.nix
index c80bd2c59a28..abe474d92140 100644
--- a/pkgs/by-name/as/asmjit/package.nix
+++ b/pkgs/by-name/as/asmjit/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "asmjit";
-  version = "0-unstable-2025-12-13";
+  version = "0-unstable-2026-01-03";
 
   src = fetchFromGitHub {
     owner = "asmjit";
     repo = "asmjit";
-    rev = "c87860217e43e2a06060fcaae5b468f6a55b9963";
-    hash = "sha256-9JSAONQe5cS/dP5GLd5TJroOPPeI7IEmt/8WDq6MP2k=";
+    rev = "f64c90818ff2ef87ec4f73f44d0a7e73fbff3229";
+    hash = "sha256-+tDWV25KxC+0hhnyC/9b7ixpP7PZsUHzTZB8KmpWtO8=";
   };
 
   nativeBuildInputs = [
