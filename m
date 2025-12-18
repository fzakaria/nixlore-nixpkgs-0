From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deploy-rs: 0-unstable-2024-06-05 -> 0-unstable-2025-12-18
Date: Thu, 18 Dec 2025 21:37:12 +0000
Message-ID: <472187.patch.a8efe46a5cdc@nixpkgs.nixlore.dev>
In-Reply-To: <472187@nixpkgs.nixlore.dev>
References: <472187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472187/commits/a8efe46a5cdc1e425e5b81fe3392f4811673c89a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/serokell/deploy-rs/compare/6bc76b872374845ba9d645a2f012b764fecd765f...d5eff7f948535b9c723d60cd8239f8f11ddc90fa
(cherry picked from commit 8f66e799dc53b63b6ef5a6a5d6372bab79d17b70)
---
 pkgs/by-name/de/deploy-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deploy-rs/package.nix b/pkgs/by-name/de/deploy-rs/package.nix
index ecd717721468..f5e6522fdbe4 100644
--- a/pkgs/by-name/de/deploy-rs/package.nix
+++ b/pkgs/by-name/de/deploy-rs/package.nix
@@ -6,13 +6,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "deploy-rs";
-  version = "0-unstable-2025-06-05";
+  version = "0-unstable-2025-12-18";
 
   src = fetchFromGitHub {
     owner = "serokell";
     repo = "deploy-rs";
-    rev = "6bc76b872374845ba9d645a2f012b764fecd765f";
-    hash = "sha256-hXh76y/wDl15almBcqvjryB50B0BaiXJKk20f314RoE=";
+    rev = "d5eff7f948535b9c723d60cd8239f8f11ddc90fa";
+    hash = "sha256-znKOwPXQnt3o7lDb3hdf19oDo0BLP4MfBOYiWkEHoik=";
   };
 
   cargoHash = "sha256-9O93YTEz+e2oxenE0gwxsbz55clbKo9+37yVOqz7ErE=";
