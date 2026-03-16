From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apx-gui: 1.0.6 -> 1.1.0
Date: Mon, 16 Mar 2026 18:18:41 +0000
Message-ID: <500474.patch.1fe84fb27e91@nixpkgs.nixlore.dev>
In-Reply-To: <500474@nixpkgs.nixlore.dev>
References: <500474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500474/commits/1fe84fb27e9109528926fd01665b01409e706f47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apx-gui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apx-gui/package.nix b/pkgs/by-name/ap/apx-gui/package.nix
index 5fd380c541e4..cec8c2d96f0b 100644
--- a/pkgs/by-name/ap/apx-gui/package.nix
+++ b/pkgs/by-name/ap/apx-gui/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "apx-gui";
-  version = "1.0.6";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "Vanilla-OS";
     repo = "apx-gui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qcuc7qVfI/mMhR8lNW8m3oBTMzjzlcycRL7Kvvf5N3o=";
+    hash = "sha256-FE/QoDzpTMez0nQWsIe8HTkwtXBGiQvZKyjfui6sqhY=";
   };
 
   strictDeps = true;
