From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] fishPlugins.humantime-fish: fix version date
Date: Fri, 07 Aug 2026 01:26:11 +0000
Message-ID: <550063.patch.635cb2d13544@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/635cb2d135449d9bab2d3ac8c56b2847166c9e2c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jorgebucaran/humantime.fish/commit/53b2adb4c6aff0da569c931a3cc006efcd0e7219 was made at 2021-01-16
---
 pkgs/shells/fish/plugins/humantime-fish.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/humantime-fish.nix b/pkgs/shells/fish/plugins/humantime-fish.nix
index 89be08861cdf..5f9088f03f1e 100644
--- a/pkgs/shells/fish/plugins/humantime-fish.nix
+++ b/pkgs/shells/fish/plugins/humantime-fish.nix
@@ -6,7 +6,7 @@
 }:
 buildFishPlugin {
   pname = "humantime-fish";
-  version = "1.0.0-unstable-2022-04-08";
+  version = "1.0.0-unstable-2021-01-16";
 
   src = fetchFromGitHub {
     owner = "jorgebucaran";
