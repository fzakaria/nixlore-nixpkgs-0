From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workstyle: fix invalid unstable version scheme
Date: Sat, 29 Aug 2026 18:21:28 +0000
Message-ID: <557773.patch.f358d751fa15@nixpkgs.nixlore.dev>
In-Reply-To: <557773@nixpkgs.nixlore.dev>
References: <557773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557773/commits/f358d751fa1554c55ed9c60684fb2cf80d75578b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/wo/workstyle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/workstyle/package.nix b/pkgs/by-name/wo/workstyle/package.nix
index 27ca6ad8e051..7829764c9518 100644
--- a/pkgs/by-name/wo/workstyle/package.nix
+++ b/pkgs/by-name/wo/workstyle/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "workstyle";
-  version = "unstable-2023-08-23";
+  version = "0-unstable-2023-04-15";
 
   src = fetchFromGitHub {
     owner = "pierrechevalier83";
