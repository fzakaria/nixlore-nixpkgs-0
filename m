From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.rocks-{dev,git}-nvim: init
Date: Sat, 10 Jan 2026 13:24:30 +0000
Message-ID: <478731.patch.0f230a70caf6@nixpkgs.nixlore.dev>
In-Reply-To: <478731@nixpkgs.nixlore.dev>
References: <478731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478731/commits/0f230a70caf65a892031fd19d80ff5b2c27f857f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lua packages existed but not the vimPlugins instances
---
 pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
index d23da3fe133b..b8c8dccb4960 100644
--- a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
@@ -38,6 +38,8 @@ let
     "plenary-nvim"
     "rest-nvim"
     "rocks-config-nvim"
+    "rocks-dev-nvim"
+    "rocks-git-nvim"
     "rocks-nvim"
     "rtp-nvim"
     "rustaceanvim"
