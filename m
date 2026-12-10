From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.nvm: 3.0.0 -> 3.1.0
Date: Thu, 10 Dec 2026 08:17:45 +0000
Message-ID: <600229.patch.0cc5a6a576ee@nixpkgs.nixlore.dev>
In-Reply-To: <600229@nixpkgs.nixlore.dev>
References: <600229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600229/commits/0cc5a6a576ee098824d83204a1a61886b0fa16c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/nvm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/nvm.nix b/pkgs/shells/fish/plugins/nvm.nix
index 930d3570df3e..6ddb841ace56 100644
--- a/pkgs/shells/fish/plugins/nvm.nix
+++ b/pkgs/shells/fish/plugins/nvm.nix
@@ -5,12 +5,12 @@
 }:
 buildFishPlugin (finalAttrs: {
   pname = "nvm";
-  version = "3.0.0";
+  version = "3.1.0";
   src = fetchFromGitHub {
     owner = "jorgebucaran";
     repo = "nvm.fish";
     tag = finalAttrs.version;
-    hash = "sha256-LyIsLe/NFsVb8rH7NpHqweuqO6QZDmS5I/AYRy7tXPs=";
+    hash = "sha256-kZeMx1hWuH9aH/+lSjWGCXlEYNxFZGDesowN0So3Og8=";
   };
 
   meta = {
