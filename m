From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ejson2env: 2.0.8 -> 2.0.9
Date: Sun, 18 Oct 2026 20:16:25 +0000
Message-ID: <575737.patch.da561b4b64e1@nixpkgs.nixlore.dev>
In-Reply-To: <575737@nixpkgs.nixlore.dev>
References: <575737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575737/commits/da561b4b64e1ed2c05ff29ff7e13d49f343b06d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejson2env/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ej/ejson2env/package.nix b/pkgs/by-name/ej/ejson2env/package.nix
index 85c15ac3b31e..75a78a0ad36b 100644
--- a/pkgs/by-name/ej/ejson2env/package.nix
+++ b/pkgs/by-name/ej/ejson2env/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ejson2env";
-  version = "2.0.8";
+  version = "2.0.9";
 
   src = fetchFromGitHub {
     owner = "Shopify";
     repo = "ejson2env";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-0DKKdu1b/gjwtKycdXrV3hzAeGmvK41MlZbltcEzj/g=";
+    sha256 = "sha256-u7fn2+pinlhT5NhfXrY0iR9txbNa56dFnB1TMHQsAq8=";
   };
 
-  vendorHash = "sha256-UskdGQbLR4W7ucC0foMWim8o9BqyE5o0Nza9yVBTftY=";
+  vendorHash = "sha256-62+7h2nocb6DFMdlcKrtiHtArs7uyk1hrXm6PAOf38Y=";
 
   ldflags = [
     "-s"
