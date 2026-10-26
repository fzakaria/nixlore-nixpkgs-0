From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] reaction-plugins: share cargoDeps from reaction derivation
Date: Mon, 26 Oct 2026 17:49:36 +0000
Message-ID: <579314.patch.87b1fa182f30@nixpkgs.nixlore.dev>
In-Reply-To: <579314@nixpkgs.nixlore.dev>
References: <579314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579314/commits/87b1fa182f306a7fc14fb9500187598bb64adcb0
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 6d778350a5c29eef978bf8997baeeb42eced29ec)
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
 
