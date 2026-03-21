From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zsh-fzf-tab: 1.2.0 -> 1.3.0
Date: Sat, 21 Mar 2026 17:50:44 +0000
Message-ID: <502005.patch.d7457caa6a0a@nixpkgs.nixlore.dev>
In-Reply-To: <502005@nixpkgs.nixlore.dev>
References: <502005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502005/commits/d7457caa6a0ade0f5a9165a0214887a19dccebd6
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-fzf-tab/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-fzf-tab/package.nix b/pkgs/by-name/zs/zsh-fzf-tab/package.nix
index a6f8c75be9bd..cd540161f611 100644
--- a/pkgs/by-name/zs/zsh-fzf-tab/package.nix
+++ b/pkgs/by-name/zs/zsh-fzf-tab/package.nix
@@ -13,13 +13,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "zsh-fzf-tab";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "Aloxaf";
     repo = "fzf-tab";
     rev = "v${version}";
-    hash = "sha256-q26XVS/LcyZPRqDNwKKA9exgBByE0muyuNb0Bbar2lY=";
+    hash = "sha256-8atbysoOyCBW2OYKmdc91x9V/Mk3eyg3hvzvhJpQ32w=";
   };
 
   strictDeps = true;
@@ -96,8 +96,12 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://github.com/Aloxaf/fzf-tab";
     description = "Replace zsh's default completion selection menu with fzf";
+    changelog = "https://github.com/Aloxaf/fzf-tab/releases/tag/v${finalAttrs.version}"
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ diredocks ];
+    maintainers = with lib.maintainers; [
+      diredocks
+      miniharinn
+    ];
     platforms = lib.platforms.unix;
   };
 }
