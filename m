From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamdeck-ui: 4.1.4 -> 4.1.5
Date: Mon, 26 Oct 2026 03:53:15 +0000
Message-ID: <579074.patch.d74f88548ea0@nixpkgs.nixlore.dev>
In-Reply-To: <579074@nixpkgs.nixlore.dev>
References: <579074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579074/commits/d74f88548ea089ae2c8da8d3384100afa52d9702
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/streamdeck-ui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/streamdeck-ui/package.nix b/pkgs/by-name/st/streamdeck-ui/package.nix
index 2a4af3a104c0..1234949f3105 100644
--- a/pkgs/by-name/st/streamdeck-ui/package.nix
+++ b/pkgs/by-name/st/streamdeck-ui/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "streamdeck-ui";
-  version = "4.1.4";
+  version = "4.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "streamdeck-linux-gui";
     owner = "streamdeck-linux-gui";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-XRtIkDyLick9Pq55Br7lQb6FoygMs4DZEJoAD2/o+pQ=";
+    hash = "sha256-SaK5PNtS0Z5QYPIGLg80nvAQgX5ubULluc4dbCpiMpo=";
   };
 
   pythonRelaxDeps = [
