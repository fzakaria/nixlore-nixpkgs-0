From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: add missing dependencies for winetricks
Date: Sat, 14 Feb 2026 14:43:08 +0000
Message-ID: <490407.patch.6df1fdca5cbd@nixpkgs.nixlore.dev>
In-Reply-To: <490407@nixpkgs.nixlore.dev>
References: <490407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490407/commits/6df1fdca5cbd0fd7d6b269dc38f7cb64f37cca35
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: https://github.com/NixOS/nixpkgs/issues/410677
---
 pkgs/by-name/lu/lutris/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 7798d2c7ed17..ea19b25337a6 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -288,6 +288,8 @@ buildFHSEnv {
       # Winetricks
       fribidi
       pango
+      libadwaita
+      gtk4
     ]
     ++ xorgDeps pkgs
     ++ gstreamerDeps pkgs
