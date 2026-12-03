From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ejson: 1.6.0 -> 1.6.1
Date: Thu, 03 Dec 2026 02:38:30 +0000
Message-ID: <596893.patch.1ede3e4ae7b0@nixpkgs.nixlore.dev>
In-Reply-To: <596893@nixpkgs.nixlore.dev>
References: <596893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596893/commits/1ede3e4ae7b0ad2303fa2b459df07230780a952b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejson/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ej/ejson/package.nix b/pkgs/by-name/ej/ejson/package.nix
index 0d95290506e5..d8796d6ccd35 100644
--- a/pkgs/by-name/ej/ejson/package.nix
+++ b/pkgs/by-name/ej/ejson/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ejson";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "Shopify";
     repo = "ejson";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Tkr/o2hjbUiaoTBPesQ+ZIPeJteS/rsqGJBo2dvfqEc=";
+    sha256 = "sha256-kODtwNi9g7g/gX3jEII9BiftDlg7Gv4Q2JS1pvwjnDg=";
   };
 
-  vendorHash = "sha256-vT9A4d+e+iOie5TNbu5EyPi5OZJ/m8Not3tCQc7Xwn8=";
+  vendorHash = "sha256-/CN29g4MWLr7C4hFoJEt2CzSoU5lja90brZTkmUITaE=";
 
   ldflags = [
     "-s"
