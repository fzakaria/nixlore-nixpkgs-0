From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] halloy: remove useFetchCargoVendor usage
Date: Sat, 02 Aug 2025 00:22:25 +0000
Message-ID: <430250.patch.31baa21c61ea@nixpkgs.nixlore.dev>
In-Reply-To: <430250@nixpkgs.nixlore.dev>
References: <430250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430250/commits/31baa21c61ea074695196c79dc9ea50512e47ceb
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 398b16e16cc688d8ffcf820d1ec50a55da44a108)
---
 pkgs/by-name/ha/halloy/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index c91836ad164c..307e76724c96 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -27,7 +27,6 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-ijSUGiAowxSqYwH3OxSWiGvm99n88ETJxAFn5x4m/BE=";
   };
 
-  useFetchCargoVendor = true;
   cargoHash = "sha256-j4lx3sSQZ7BKl+d5nFJQkMhgQWjn0xkNNCWMlbKLwVQ=";
 
   nativeBuildInputs = [
