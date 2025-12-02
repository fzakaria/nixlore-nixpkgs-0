From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] par-lang: 0-unstable-2025-11-20 -> 0-unstable-2025-12-02
Date: Tue, 02 Dec 2025 21:07:38 +0000
Message-ID: <467271.patch.08dad38bd716@nixpkgs.nixlore.dev>
In-Reply-To: <467271@nixpkgs.nixlore.dev>
References: <467271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467271/commits/08dad38bd716e4b8f873596ae84cc0304cacd0e9
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/faiface/par-lang/compare/1f6671068d93defdd14a7ff86b9fc167b6949906...aa01ca58034b91f64b3ad5c849bb0e97762221af
---
 pkgs/by-name/pa/par-lang/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/par-lang/package.nix b/pkgs/by-name/pa/par-lang/package.nix
index 719a6ebaf921..f5bb6aefcede 100644
--- a/pkgs/by-name/pa/par-lang/package.nix
+++ b/pkgs/by-name/pa/par-lang/package.nix
@@ -16,13 +16,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "par-lang";
-  version = "0-unstable-2025-11-20";
+  version = "0-unstable-2025-12-02";
 
   src = fetchFromGitHub {
     owner = "faiface";
     repo = "par-lang";
-    rev = "1f6671068d93defdd14a7ff86b9fc167b6949906";
-    hash = "sha256-skBH5m/cJ7CZJqfDtKxk8AqaP/dwGCmEb9CDtmMUzlU=";
+    rev = "aa01ca58034b91f64b3ad5c849bb0e97762221af";
+    hash = "sha256-W68fareSkbnHnFy0IFIShOebC0cCcWqRWoaez3drsYI=";
   };
 
   cargoHash = "sha256-sW+gAIp/DjlTo44QDXpP6COrCK/CcDlx3no284MEQJo=";
