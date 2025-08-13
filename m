From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: 0-unstable-2025-07-10 -> 0-unstable-2025-07-30
Date: Wed, 13 Aug 2025 12:37:14 +0000
Message-ID: <433379.patch.1f3ae37aeeec@nixpkgs.nixlore.dev>
In-Reply-To: <433379@nixpkgs.nixlore.dev>
References: <433379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433379/commits/1f3ae37aeeec21ba10d93ef85adc865346a1abc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index aaf098d19d35..493757e0ef3b 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -28,14 +28,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wezterm";
-  version = "0-unstable-2025-07-10";
+  version = "0-unstable-2025-07-30";
 
   src = fetchFromGitHub {
     owner = "wez";
     repo = "wezterm";
-    rev = "85c587f9f3d8be49dfa252da116fc9ca290df113";
+    rev = "6a493f88fab06a792308e0c704790390fd3c6232";
     fetchSubmodules = true;
-    hash = "sha256-hyyKC5BXeIbgP+bXxtvIz1LZUDoUJ6+em/PrX/TEg4k=";
+    hash = "sha256-ilDUBkXKo3N83ew3I+Ic48SBjraCs3OyjVXlTItX0mU=";
   };
 
   postPatch = ''
