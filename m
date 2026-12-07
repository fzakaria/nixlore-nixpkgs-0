From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecpdap: 0.3.0 -> 0.4.0
Date: Mon, 07 Dec 2026 01:16:58 +0000
Message-ID: <598539.patch.05014ac021ad@nixpkgs.nixlore.dev>
In-Reply-To: <598539@nixpkgs.nixlore.dev>
References: <598539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598539/commits/05014ac021ad8a9c359f594b6a92ed51face9459
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecpdap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ec/ecpdap/package.nix b/pkgs/by-name/ec/ecpdap/package.nix
index f77a375e558a..67ed626fee83 100644
--- a/pkgs/by-name/ec/ecpdap/package.nix
+++ b/pkgs/by-name/ec/ecpdap/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ecpdap";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "adamgreig";
     repo = "ecpdap";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-8YmdwhRYNOSAAa0hTC9f5nm+TDg2GiMbML+qNxJP3lw=";
+    sha256 = "sha256-/sv/6oZBqnq/dgS5zz52PbBc9rqRVYZim+3rf5wn+NU=";
   };
 
-  cargoHash = "sha256-Qz5yc3skpItCdoK4ffLbcT99YcOkvGfm3A/+QZ6FbBw=";
+  cargoHash = "sha256-qdc6nuvjjyEOwQ5tM0vz+BptLkyIBqNhxEFED0XHUwM=";
 
   nativeBuildInputs = [ pkg-config ];
 
