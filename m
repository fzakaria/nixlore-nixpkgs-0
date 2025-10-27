From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2025-10-24 -> 0-unstable-2025-10-25
Date: Mon, 27 Oct 2025 11:26:52 +0000
Message-ID: <456167.patch.f85df393f030@nixpkgs.nixlore.dev>
In-Reply-To: <456167@nixpkgs.nixlore.dev>
References: <456167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456167/commits/f85df393f03089504f618093c16f024d177cfd24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 3ddd98aeb6e7..6ada8f55c1ee 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -8,12 +8,12 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "0-unstable-2025-10-24";
+  version = "0-unstable-2025-10-25";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "1548a725f07c2c6113379a8c5566c2e4c4dfc91f";
-    hash = "sha256-SgZFdjoSlmRS+eMbAIVPsDnwDEmzA/YFhgdHij3Qq38=";
+    rev = "6aaec4681f415cd7c87519b4acd61720525cdda1";
+    hash = "sha256-77PoCq072udYDsplW1ENQbw/8lQqXrEiPFh2e/oAqVw=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
