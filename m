From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: 0-unstable-2025-10-05 -> 0-unstable-2025-10-14
Date: Fri, 17 Oct 2025 23:01:05 +0000
Message-ID: <453067.patch.3e00b2897e99@nixpkgs.nixlore.dev>
In-Reply-To: <453067@nixpkgs.nixlore.dev>
References: <453067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453067/commits/3e00b2897e99a733664cdd2dd48f8dcadda7ac7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index a729c9b9bfe4..2e37932cc914 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -28,14 +28,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wezterm";
-  version = "0-unstable-2025-10-05";
+  version = "0-unstable-2025-10-14";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "db5d7437389eac5f63ad32e3b50d95b2b86065d1";
+    rev = "64f2907c635b7bab407ac300b2261c77a85c1c8e";
     fetchSubmodules = true;
-    hash = "sha256-4OzgrXsSq68CP6iImhqW896X6ekv2seg4kaH3md6QLs=";
+    hash = "sha256-o/SSN18DmoN5LsB9RvWuAw7voGevOR5DqPBheqmq7AI=";
   };
 
   postPatch = ''
