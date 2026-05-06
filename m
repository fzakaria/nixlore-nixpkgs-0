From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonplaceholder: 0.3.3-unstable-2021-06-14 -> 0-unstable-2021-06-14
Date: Wed, 06 May 2026 09:44:23 +0000
Message-ID: <517244.patch.b64514e0b40c@nixpkgs.nixlore.dev>
In-Reply-To: <517244@nixpkgs.nixlore.dev>
References: <517244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517244/commits/b64514e0b40ce6c7bbcbfdc95a7d89c7d3e59f9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonplaceholder/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/js/jsonplaceholder/package.nix b/pkgs/by-name/js/jsonplaceholder/package.nix
index 92ad875d22e9..93996f60ddfd 100644
--- a/pkgs/by-name/js/jsonplaceholder/package.nix
+++ b/pkgs/by-name/js/jsonplaceholder/package.nix
@@ -9,7 +9,7 @@
 
 buildNpmPackage {
   pname = "jsonplaceholder";
-  version = "0.3.3-unstable-2021-06-14";
+  version = "0-unstable-2021-06-14";
 
   src = fetchFromGitHub {
     owner = "typicode";
