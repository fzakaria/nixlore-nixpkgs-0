From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.ukiyo: 0-unstable-2026-01-29 -> 0-unstable-2026-02-02
Date: Fri, 13 Feb 2026 13:54:11 +0000
Message-ID: <490118.patch.0354a6ad80c2@nixpkgs.nixlore.dev>
In-Reply-To: <490118@nixpkgs.nixlore.dev>
References: <490118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490118/commits/0354a6ad80c2ec98c61b76848ddd31e35dd18dfd
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update adds five new themes with 17 variants in tmux-ukiyo
---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 4148f77b408c..dc31c76a8eb0 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -425,12 +425,12 @@ in
 
   ukiyo = mkTmuxPlugin {
     pluginName = "ukiyo";
-    version = "0-unstable-2026-01-30";
+    version = "0-unstable-2026-02-02";
     src = fetchFromGitHub {
       owner = "Nybkox";
       repo = "tmux-ukiyo";
-      rev = "14fdf51ad16f7b81019c53b987877e78e697f51b";
-      hash = "sha256-ILQVOQ6cfG7I7hFN72mgSTc0AZZW4WWHSxwWKbK0piY=";
+      rev = "dd8730a2a41da79425c11c0cea69e0bd81545e19";
+      hash = "sha256-jOcGNKb8QrIgT7l3D3RiJOPIC9JU1rOy8tk0x5ULrdc=";
     };
     meta = {
       homepage = "https://github.com/Nybkox/tmux-ukiyo";
