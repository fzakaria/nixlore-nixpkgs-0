From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-s: 0.0.11 -> 0.0.12
Date: Sat, 30 Aug 2025 01:41:27 +0000
Message-ID: <438469.patch.2f93bbed9ad5@nixpkgs.nixlore.dev>
In-Reply-To: <438469@nixpkgs.nixlore.dev>
References: <438469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438469/commits/2f93bbed9ad5eae0f15c9fb8cff40518cd9788f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-s/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh-s/package.nix b/pkgs/by-name/gh/gh-s/package.nix
index fb5d0cc431d8..859fd5c09782 100644
--- a/pkgs/by-name/gh/gh-s/package.nix
+++ b/pkgs/by-name/gh/gh-s/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "gh-s";
-  version = "0.0.11";
+  version = "0.0.12";
 
   src = fetchFromGitHub {
     owner = "gennaro-tedesco";
     repo = "gh-s";
     rev = "v${version}";
-    hash = "sha256-I1r3FW+qWKRFukeXot009CbH/JbYeCjvoRKrvsyjDJE=";
+    hash = "sha256-+jAJicvk6N2PfOTBR5H9nP3xTiBq4oYfNLvxN4sKvh4=";
   };
 
   vendorHash = "sha256-5UJAgsPND6WrOZZ5PUZNdwd7/0NPdhD1SaZJzZ+2VvM=";
