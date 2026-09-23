From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpx: 0.1.4 -> 0.2.1
Date: Wed, 23 Sep 2026 18:30:51 +0000
Message-ID: <566285.patch.34e0e5a57291@nixpkgs.nixlore.dev>
In-Reply-To: <566285@nixpkgs.nixlore.dev>
References: <566285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566285/commits/34e0e5a572916f67db93adc35a164184fbf9c3ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cp/cpx/package.nix b/pkgs/by-name/cp/cpx/package.nix
index 6273afc48026..cc935e7e465b 100644
--- a/pkgs/by-name/cp/cpx/package.nix
+++ b/pkgs/by-name/cp/cpx/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cpx";
-  version = "0.1.4";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "11happy";
     repo = "cpx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1TjUlV0l4JnSSmmCprEy6wT1v7RPdsuhrnuKbkHiMkw=";
+    hash = "sha256-pQ8Z/0zlxuWiGfWBE5hA1mj/G7Zc2WSK41uu5PN1bfs=";
   };
 
-  cargoHash = "sha256-zc2R9cm/dDJqDVp2osLXxY0O0MK6gLVG0bxt40bl9wY=";
+  cargoHash = "sha256-vf4uOZBfV6aUIC07pmk+D2izqKIw9AvCrHYCU+Dyysc=";
 
   doInstallCheck = true;
 
