From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] reaction-plugins: share cargoDeps from reaction derivation
Date: Mon, 19 Oct 2026 08:05:39 +0000
Message-ID: <575873.patch.6d778350a5c2@nixpkgs.nixlore.dev>
In-Reply-To: <575873@nixpkgs.nixlore.dev>
References: <575873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575873/commits/6d778350a5c29eef978bf8997baeeb42eced29ec
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/re/reaction/plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reaction/plugins/default.nix b/pkgs/by-name/re/reaction/plugins/default.nix
index 37be39a9bd2d..042437429398 100644
--- a/pkgs/by-name/re/reaction/plugins/default.nix
+++ b/pkgs/by-name/re/reaction/plugins/default.nix
@@ -16,7 +16,7 @@
           version
           src
           patches
-          cargoHash
+          cargoDeps
           ;
         buildAndTestSubdir = "plugins/${name}";
 
