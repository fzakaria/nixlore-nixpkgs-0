From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goose: 3.30.0 -> 3.30.1
Date: Mon, 23 Nov 2026 06:44:27 +0000
Message-ID: <591987.patch.9e89d7c7b73b@nixpkgs.nixlore.dev>
In-Reply-To: <591987@nixpkgs.nixlore.dev>
References: <591987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591987/commits/9e89d7c7b73be44a4fb7f2e9f187b29d26fd2026
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goose/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goose/package.nix b/pkgs/by-name/go/goose/package.nix
index 4f248dd911fc..fcfe93b20073 100644
--- a/pkgs/by-name/go/goose/package.nix
+++ b/pkgs/by-name/go/goose/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "goose";
-  version = "3.30.0";
+  version = "3.30.1";
 
   src = fetchFromGitHub {
     owner = "pressly";
     repo = "goose";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pWpvqXcWo5syU4eoMoJ34s+oBX+3qafjG1bUGYI6XuM=";
+    hash = "sha256-Od+U34GQj2JfNNVR8nn1bmEjT7viU+z92Ep5bAjqUno=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-nphSQeak6TkYLZiwIB/iJMUvtm+gJEcqUG6gteWIcTs=";
+  vendorHash = "sha256-XfNZMFB11phhvzseGYONq99zlTnKoectfJI25FGzB2g=";
 
   # skipping: end-to-end tests require a docker daemon
   postPatch = ''
