From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memtier-benchmark: 2.6.1 -> 2.6.2
Date: Tue, 08 Dec 2026 04:49:21 +0000
Message-ID: <599065.patch.9bc277362f5a@nixpkgs.nixlore.dev>
In-Reply-To: <599065@nixpkgs.nixlore.dev>
References: <599065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599065/commits/9bc277362f5a95861d8cd21a075e624adecfb151
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtier-benchmark/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memtier-benchmark/package.nix b/pkgs/by-name/me/memtier-benchmark/package.nix
index be1090cc4852..7bfe0796f855 100644
--- a/pkgs/by-name/me/memtier-benchmark/package.nix
+++ b/pkgs/by-name/me/memtier-benchmark/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "memtier-benchmark";
-  version = "2.6.1";
+  version = "2.6.2";
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "memtier_benchmark";
     tag = finalAttrs.version;
-    hash = "sha256-vev3KiihcxaL7mS0FewOUBq6iCX/1/TjQfVRACFSyVg=";
+    hash = "sha256-bHqOCSsBwgFrqEMj3DsAxQjEpa9CYK+lLYE1oeOWOAI=";
   };
 
   nativeBuildInputs = [
