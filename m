From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: 0-unstable-2025-10-14 -> 0-unstable-2025-10-23
Date: Sun, 09 Nov 2025 09:26:20 +0000
Message-ID: <460008.patch.cfc07b9d6806@nixpkgs.nixlore.dev>
In-Reply-To: <460008@nixpkgs.nixlore.dev>
References: <460008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460008/commits/cfc07b9d6806caf8559f4104c92e0c155e0fc406
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 2e37932cc914..43542e8593f6 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -28,14 +28,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wezterm";
-  version = "0-unstable-2025-10-14";
+  version = "0-unstable-2025-10-23";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "64f2907c635b7bab407ac300b2261c77a85c1c8e";
+    rev = "b6e75fd7c8f9c9ad5af4efbba1d28df0969f6b17";
     fetchSubmodules = true;
-    hash = "sha256-o/SSN18DmoN5LsB9RvWuAw7voGevOR5DqPBheqmq7AI=";
+    hash = "sha256-t99sVnRzfJUa6b6h55nFy/Xpkeeeph5ugZBl98N0jEg=";
   };
 
   postPatch = ''
