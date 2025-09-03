From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitti3: unstable-2021-09-11 -> 0.4.1
Date: Wed, 03 Sep 2025 23:36:28 +0000
Message-ID: <440016.patch.69c517969ad2@nixpkgs.nixlore.dev>
In-Reply-To: <440016@nixpkgs.nixlore.dev>
References: <440016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440016/commits/69c517969ad27a3c01ad00add3c5894cde9fc9ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/kitti3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/kitti3.nix b/pkgs/applications/window-managers/i3/kitti3.nix
index 68e958c497b9..96425be35e12 100644
--- a/pkgs/applications/window-managers/i3/kitti3.nix
+++ b/pkgs/applications/window-managers/i3/kitti3.nix
@@ -8,7 +8,7 @@
 
 buildPythonApplication rec {
   pname = "kitti3";
-  version = "unstable-2021-09-11";
+  version = "0.4.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
