From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pigma: enable structured attributes
Date: Fri, 27 Nov 2026 02:47:07 +0000
Message-ID: <593947.patch.2c43191d673a@nixpkgs.nixlore.dev>
In-Reply-To: <593947@nixpkgs.nixlore.dev>
References: <593947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593947/commits/2c43191d673a125d7b7667cd63b8c33ad855a89b
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pigma/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/pigma/package.nix b/pkgs/by-name/pi/pigma/package.nix
index e70e26671e6e..b7819302dcc2 100644
--- a/pkgs/by-name/pi/pigma/package.nix
+++ b/pkgs/by-name/pi/pigma/package.nix
@@ -14,6 +14,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pigma";
   version = "0.3.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "akirco";
     repo = "pigma";
