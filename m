From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.sponsorblock-minimal: 0-unstable-2023-08-20 -> 0-unstable-2025-09-09
Date: Thu, 11 Sep 2025 00:31:24 +0000
Message-ID: <441920.patch.3e10ae6e7bb4@nixpkgs.nixlore.dev>
In-Reply-To: <441920@nixpkgs.nixlore.dev>
References: <441920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441920/commits/3e10ae6e7bb407f48a83da6349576c403f1c13e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/mpv/scripts/sponsorblock-minimal.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix b/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix
index 681815459091..071097720686 100644
--- a/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix
+++ b/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix
@@ -9,15 +9,15 @@
 
 buildLua {
   pname = "mpv_sponsorblock_minimal";
-  version = "0-unstable-2023-08-20";
+  version = "0-unstable-2025-09-09";
   scriptPath = "sponsorblock_minimal.lua";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "jouni";
     repo = "mpv_sponsorblock_minimal";
-    rev = "ca2844b8cf7674bfccd282d389a50427742251d3";
-    hash = "sha256-28HWZ6nOhKiE+5Ya1N3Vscd8aeH9OKS0t72e/xPfFQQ=";
+    rev = "fc0db1fbffc873ca02ced7602274393fde8857e5";
+    hash = "sha256-DOgJ1gZybfIFJQ5qt4B93ugHz1o+RJ7E8Cnb7itYfTs=";
   };
   passthru.updateScript = unstableGitUpdater { };
 
