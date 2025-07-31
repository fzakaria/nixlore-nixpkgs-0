From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scuba: 2.14.0 -> 2.14.1
Date: Thu, 31 Jul 2025 19:09:05 +0000
Message-ID: <429925.patch.5fef7aa70d89@nixpkgs.nixlore.dev>
In-Reply-To: <429925@nixpkgs.nixlore.dev>
References: <429925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429925/commits/5fef7aa70d8906bd8d05e0127ca94d8477182b71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scuba/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scuba/package.nix b/pkgs/by-name/sc/scuba/package.nix
index af8b00cfcdda..3f73dd5a892b 100644
--- a/pkgs/by-name/sc/scuba/package.nix
+++ b/pkgs/by-name/sc/scuba/package.nix
@@ -6,13 +6,13 @@
 }:
 
 let
-  version = "2.14.0";
+  version = "2.14.1";
 
   src = fetchFromGitHub {
     owner = "JonathonReinhart";
     repo = "scuba";
     tag = "v${version}";
-    hash = "sha256-AX70js/bvt88zWJlXpuHIeBsBRfAL4qZjuthPFKSnFI=";
+    hash = "sha256-AbaBTI/gz5lifjMx00sxuUl1MxhYM93iKfGdpHsLjzk=";
   };
 
   # This must be built statically because scuba will execute unknown docker environments
