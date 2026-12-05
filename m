From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aravis: 0.8.36 -> 0.8.37
Date: Sat, 05 Dec 2026 10:47:22 +0000
Message-ID: <597883.patch.9f91e5f1e785@nixpkgs.nixlore.dev>
In-Reply-To: <597883@nixpkgs.nixlore.dev>
References: <597883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597883/commits/9f91e5f1e785bcbd8bcb1db1698f01b8fa9f78ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/aravis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/aravis/package.nix b/pkgs/by-name/ar/aravis/package.nix
index 189246502cf2..a48122dc115e 100644
--- a/pkgs/by-name/ar/aravis/package.nix
+++ b/pkgs/by-name/ar/aravis/package.nix
@@ -32,13 +32,13 @@ assert enableViewer -> wrapGAppsHook3 != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aravis";
-  version = "0.8.36";
+  version = "0.8.37";
 
   src = fetchFromGitHub {
     owner = "AravisProject";
     repo = "aravis";
     tag = finalAttrs.version;
-    hash = "sha256-4t3uGTE+Y8kPOmpl13B0ZixllRzNh9w1Bg7DfAqCg+Y=";
+    hash = "sha256-JVSiORBL3KVbfexXE6yDzwlfVATcfuQLRP/Pnjj7i7A=";
   };
 
   outputs = [
