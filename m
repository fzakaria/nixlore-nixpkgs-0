From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-nova: 1.2.0 -> 1.2.1
Date: Fri, 26 Jun 2026 13:25:00 +0000
Message-ID: <535656.patch.5283ebcd447d@nixpkgs.nixlore.dev>
In-Reply-To: <535656@nixpkgs.nixlore.dev>
References: <535656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535656/commits/5283ebcd447d1b838ccd18363a07fbba3e29efe7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index c4ae37f164e1..415425d7ef9b 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1328,12 +1328,12 @@ in
   tmux-nova = mkTmuxPlugin rec {
     pluginName = "tmux-nova";
     rtpFilePath = "nova.tmux";
-    version = "1.2.0";
+    version = "1.2.1";
     src = fetchFromGitHub {
       owner = "o0th";
       repo = "tmux-nova";
       rev = "v${version}";
-      hash = "sha256-0LIql8as2+OendEHVqR0F3pmQTxC1oqapwhxT+34lJo=";
+      hash = "sha256-jveaXbOL3vbI0DzDxeftCDN3D3PA8POA1Gf3cHDr49s=";
     };
     meta = {
       homepage = "https://github.com/o0th/tmux-nova";
