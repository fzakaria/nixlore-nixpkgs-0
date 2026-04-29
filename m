From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hwatch: 0.3.19 -> 0.4.2
Date: Wed, 29 Apr 2026 16:47:27 +0000
Message-ID: <514788.patch.111c44c58172@nixpkgs.nixlore.dev>
In-Reply-To: <514788@nixpkgs.nixlore.dev>
References: <514788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514788/commits/111c44c58172ff83d439f7735fed19fe1b619d33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hw/hwatch/package.nix b/pkgs/by-name/hw/hwatch/package.nix
index f9e804317157..40b25187a6f4 100644
--- a/pkgs/by-name/hw/hwatch/package.nix
+++ b/pkgs/by-name/hw/hwatch/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hwatch";
-  version = "0.3.19";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "blacknon";
     repo = "hwatch";
     tag = finalAttrs.version;
-    sha256 = "sha256-lMsBzMDMgpHxcQFtfZ4K7r2WRUaVR8Ry/kPvwfzPObI=";
+    sha256 = "sha256-ic83D46CGDWRqcNJt/KcMEsnKj6rO/LsTNm247YK/Qs=";
   };
 
-  cargoHash = "sha256-UnaZZEmX5XoTVFLEFj5JkJXJkjoUBwzJokfffJTPP4M=";
+  cargoHash = "sha256-xJZpZPhjU81cb00O/FE0QGOsRKY9BG4oGMk2jNy2skw=";
 
   nativeBuildInputs = [ installShellFiles ];
 
