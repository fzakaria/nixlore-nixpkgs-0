From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.exercism-cli-fish-wrapper: 0-unstable-2026-11-26 -> 0-unstable-2026-11-29
Date: Mon, 07 Dec 2026 03:10:12 +0000
Message-ID: <598569.patch.b30f89cb95d1@nixpkgs.nixlore.dev>
In-Reply-To: <598569@nixpkgs.nixlore.dev>
References: <598569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598569/commits/b30f89cb95d1686527b3f8df74c28d3377c6981a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix b/pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix
index 2a4ebb3a0ceb..fb6b888d04a7 100644
--- a/pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix
+++ b/pkgs/shells/fish/plugins/exercism-cli-fish-wrapper.nix
@@ -6,13 +6,13 @@
 }:
 buildFishPlugin {
   pname = "exercism-cli-fish-wrapper";
-  version = "0-unstable-2026-11-26";
+  version = "0-unstable-2026-11-29";
 
   src = fetchFromGitHub {
     owner = "glennj";
     repo = "exercism-cli-fish-wrapper";
-    rev = "7710eb3f4cc5b9ec754a320c3d6216942e4214c1";
-    hash = "sha256-hWFjJ9kKPlhbtqtfdQzj+mf9YkiWOW+OktU3XiPVLQs=";
+    rev = "565deeee370cd6f4719d3700c5cc2d53c039e77b";
+    hash = "sha256-GdWFByYjaKy0OZD3Rc9CzC2uyXD46hT1LIov7YTofUQ=";
   };
 
   passthru.updateScript = unstableGitUpdater { };
