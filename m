From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-gonest: 0-unstable-2025-12-17 -> 0-unstable-2026-08-31
Date: Thu, 10 Sep 2026 20:35:54 +0000
Message-ID: <561992.patch.39b8a8a72085@nixpkgs.nixlore.dev>
In-Reply-To: <561992@nixpkgs.nixlore.dev>
References: <561992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561992/commits/39b8a8a72085343a6e5d5e047fff0be46a73ac5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-gonest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh-gonest/package.nix b/pkgs/by-name/gh/gh-gonest/package.nix
index c83f616f7ccc..4bb38a3fe1ae 100644
--- a/pkgs/by-name/gh/gh-gonest/package.nix
+++ b/pkgs/by-name/gh/gh-gonest/package.nix
@@ -10,15 +10,15 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gh-gonest";
-  version = "0-unstable-2025-12-17";
+  version = "0-unstable-2026-08-31";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "emmanuel-ferdman";
     repo = "gh-gonest";
-    rev = "4be041b29e6e102b04b00f98619c818780060a60";
-    hash = "sha256-NTqq7y/6Gw1CXgmEpj7an2bT7d5ZFjjlV4zyBthC5yw=";
+    rev = "5e9df184e59c7ccfef269f6629c4eba1da86b7bf";
+    hash = "sha256-JYevA+RDs9j2rCtmZVvz6f7ruD0AZgW06oFZ51FYIY4=";
   };
 
   strictDeps = true;
